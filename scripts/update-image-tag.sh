#!/usr/bin/env bash
set -euo pipefail

SERVICE="${1:?Usage: update-image-tag.sh SERVICE IMAGE_TAG}"
IMAGE_TAG="${2:?Usage: update-image-tag.sh SERVICE IMAGE_TAG}"
AWS_ACCOUNT_ID="${AWS_ACCOUNT_ID:?AWS_ACCOUNT_ID must be set}"

case "${SERVICE}" in
  frontend|backend|worker) ;;
  *) echo "Unsupported service: ${SERVICE}" >&2; exit 1 ;;
esac

if ! [[ "${IMAGE_TAG}" =~ ^[a-f0-9]{40}$ ]]; then
  echo "IMAGE_TAG must be a 40-character Git commit SHA." >&2
  exit 1
fi

if ! [[ "${AWS_ACCOUNT_ID}" =~ ^[0-9]{12}$ ]]; then
  echo "AWS_ACCOUNT_ID must be a 12-digit AWS account ID." >&2
  exit 1
fi

OVERLAY_FILE="kubernetes/overlays/dev/kustomization.yaml"
if [[ ! -f "${OVERLAY_FILE}" ]]; then
  echo "GitOps overlay not found: ${OVERLAY_FILE}" >&2
  exit 1
fi

IMAGE_REPOSITORY="${AWS_ACCOUNT_ID}.dkr.ecr.ap-south-1.amazonaws.com/gitops-eks-platform-dev/${SERVICE}"
yq -e -i '
  (.images[] | select(.name | endswith("/gitops-eks-platform-dev/'"${SERVICE}"'")).newName) = "'"${IMAGE_REPOSITORY}"'" |
  (.images[] | select(.name | endswith("/gitops-eks-platform-dev/'"${SERVICE}"'")).newTag) = "'"${IMAGE_TAG}"'"
' "${OVERLAY_FILE}"

echo "Updated ${SERVICE} image to ${IMAGE_REPOSITORY}:${IMAGE_TAG}"
