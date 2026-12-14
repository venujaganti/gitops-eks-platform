#!/usr/bin/env bash

set -Eeuo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

echo "======================================"
echo " GitOps EKS - Phase 10 Validation"
echo "======================================"

for tool in kubectl kustomize kubeconform terraform; do
  if ! command -v "$tool" >/dev/null 2>&1; then
    echo "ERROR: $tool is not installed."
    exit 1
  fi
done

echo
echo "1. Validating Prometheus rules..."

kustomize build \
  "$ROOT_DIR/monitoring/prometheus/rules" \
  > /tmp/monitoring-rules.yaml

echo
echo "2. Validating Prometheus resources..."

kubeconform \
  -strict \
  -summary \
  -ignore-missing-schemas \
  /tmp/monitoring-rules.yaml

echo
echo "3. Validating Terraform module..."

terraform -chdir="$ROOT_DIR/terraform/modules/observability" fmt -check -recursive

terraform -chdir="$ROOT_DIR/terraform/modules/observability" validate

echo
echo "4. Checking monitoring values files..."

if grep -R "REPLACE_WITH" \
  "$ROOT_DIR/monitoring" \
  "$ROOT_DIR/gitops/platform/monitoring" \
  "$ROOT_DIR/terraform/modules/observability"; then
  echo "WARNING: Placeholder values still need configuration."
fi

echo
echo "Phase 10 local validation checks completed."
echo "No AWS resources or Kubernetes workloads were deployed."