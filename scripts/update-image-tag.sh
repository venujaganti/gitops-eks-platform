#!/usr/bin/env bash

set -euo pipefail

SERVICE="${1:?Usage: update-image-tag.sh SERVICE IMAGE_TAG}"
IMAGE_TAG="${2:?Usage: update-image-tag.sh SERVICE IMAGE_TAG}"
AWS_ACCOUNT_ID="${AWS_ACCOUNT_ID:?AWS_ACCOUNT_ID must be set}"

case "${SERVICE}" in
  frontend|backend|worker) ;;
  *)
    echo "Unsupported service: ${SERVICE}" >&2
    exit 1
    ;;
esac

if ! [[ "${IMAGE_TAG}" =~ ^[a-f0-9]{40}$ ]]; then
  echo "IMAGE_TAG must be a 40-character Git commit SHA." >&2
  exit 1
fi

OVERLAY_FILE="kubernetes/overlays/dev/kustomization.yaml"
if [[ ! -f "${OVERLAY_FILE}" ]]; then
  echo "GitOps overlay not found: ${OVERLAY_FILE}" >&2
  exit 1
fi

IMAGE_PLACEHOLDER="ACCOUNT_ID.dkr.ecr.ap-south-1.amazonaws.com/gitops-eks-platform-dev/${SERVICE}"
IMAGE_REPOSITORY="${AWS_ACCOUNT_ID}.dkr.ecr.ap-south-1.amazonaws.com/gitops-eks-platform-dev/${SERVICE}"

yq -i '
  (.images[] | select(.name == "'"${IMAGE_PLACEHOLDER}"'").newName) = "'"${IMAGE_REPOSITORY}"'" |
  (.images[] | select(.name == "'"${IMAGE_PLACEHOLDER}"'").newTag) = "'"${IMAGE_TAG}"'"
' "${OVERLAY_FILE}"

echo "Updated ${SERVICE} image reference to ${IMAGE_REPOSITORY}:${IMAGE_TAG}"
