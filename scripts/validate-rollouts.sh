#!/usr/bin/env bash

set -Eeuo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

echo "======================================"
echo " GitOps EKS - Phase 9 Validation"
echo "======================================"

command -v kubectl >/dev/null 2>&1 || {
  echo "ERROR: kubectl is not installed."
  exit 1
}

command -v kustomize >/dev/null 2>&1 || {
  echo "ERROR: kustomize is not installed."
  exit 1
}

command -v kubeconform >/dev/null 2>&1 || {
  echo "ERROR: kubeconform is not installed."
  exit 1
}

echo
echo "Validating blue-green manifests..."

kustomize build \
  "$ROOT_DIR/argo-rollouts/examples/blue-green" \
  > /tmp/frontend-rollout.yaml

echo "Validating canary manifests..."

kustomize build \
  "$ROOT_DIR/argo-rollouts/examples/canary" \
  > /tmp/backend-rollout.yaml

echo "Validating analysis templates..."

kustomize build \
  "$ROOT_DIR/argo-rollouts/analysis" \
  > /tmp/rollout-analysis.yaml

echo "Validating GitOps progressive delivery..."

kustomize build \
  "$ROOT_DIR/gitops/platform/progressive-delivery/dev" \
  > /tmp/progressive-delivery.yaml

echo
echo "Checking YAML schemas..."

# Argo Rollouts custom resources require their CRD schemas.
# Supply a local kubeconform schema location containing the
# matching Argo Rollouts CRDs before validating custom resources.

kubeconform \
  -strict \
  -summary \
  -ignore-missing-schemas \
  /tmp/frontend-rollout.yaml \
  /tmp/backend-rollout.yaml \
  /tmp/rollout-analysis.yaml \
  /tmp/progressive-delivery.yaml

echo
echo "Phase 9 local manifest validation completed."
echo "No cluster changes or deployments were performed."