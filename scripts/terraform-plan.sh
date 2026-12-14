
#!/usr/bin/env bash
set -euo pipefail

ENVIRONMENT="${1:-dev}"

case "$ENVIRONMENT" in
  dev|staging|production)
    ;;
  *)
    echo "Usage: $0 {dev|staging|production}"
    exit 1
    ;;
esac

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
ENV_DIR="$ROOT_DIR/terraform/environments/$ENVIRONMENT"

terraform -chdir="$ENV_DIR" init
terraform -chdir="$ENV_DIR" plan -input=false
