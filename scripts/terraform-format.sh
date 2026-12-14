
#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

terraform fmt -recursive "$ROOT_DIR/terraform"

echo "Terraform formatting completed."
