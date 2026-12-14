
#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

for ENVIRONMENT in dev staging production; do
  ENV_DIR="$ROOT_DIR/terraform/environments/$ENVIRONMENT"

  echo "Validating $ENVIRONMENT"

  terraform -chdir="$ENV_DIR" init -backend=false
  terraform -chdir="$ENV_DIR" validate
done

echo "Environment validation completed."
