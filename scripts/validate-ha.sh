#!/usr/bin/env bash

set -Eeuo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

echo "======================================"
echo " GitOps EKS - Phase 11 Validation"
echo "======================================"

for tool in kubectl kustomize kubeconform terraform; do
  if ! command -v "$tool" >/dev/null 2>&1; then
    echo "ERROR: Missing required tool: $tool"
    exit 1
  fi
done

echo
echo "1. Building autoscaling manifests..."

kustomize build "$ROOT_DIR/kubernetes/autoscaling" \
  > /tmp/ha-autoscaling.yaml

echo
echo "2. Building availability manifests..."

kustomize build "$ROOT_DIR/kubernetes/availability" \
  > /tmp/ha-availability.yaml

echo
echo "3. Building Karpenter manifests..."

kustomize build "$ROOT_DIR/kubernetes/karpenter" \
  > /tmp/ha-karpenter.yaml

echo
echo "4. Building GitOps HA application..."

kustomize build "$ROOT_DIR/gitops/platform/high-availability/dev" \
  > /tmp/ha-gitops.yaml

echo
echo "5. Validating Kubernetes resources..."

kubeconform \
  -strict \
  -summary \
  -ignore-missing-schemas \
  /tmp/ha-autoscaling.yaml \
  /tmp/ha-availability.yaml \
  /tmp/ha-karpenter.yaml \
  /tmp/ha-gitops.yaml

echo
echo "6. Formatting Terraform..."

terraform -chdir="$ROOT_DIR/terraform/modules/backup" fmt -check -recursive

echo
echo "7. Checking Terraform syntax..."

terraform -chdir="$ROOT_DIR/terraform/modules/backup" validate

echo
echo "Phase 11 local validation checks completed."
echo "No AWS or Kubernetes resources were deployed."