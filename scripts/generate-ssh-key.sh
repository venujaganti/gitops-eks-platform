#!/usr/bin/env bash
set -euo pipefail

KEY_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/../terraform/environments/dev/keys" && pwd)"
PRIVATE_KEY="${KEY_DIR}/gitops-eks-dev.pem"
PUBLIC_KEY="${KEY_DIR}/gitops-eks-dev.pub"

mkdir -p "${KEY_DIR}"
if [[ -e "${PRIVATE_KEY}" || -e "${PUBLIC_KEY}" ]]; then
  echo "Key files already exist. Move them aside before generating a replacement." >&2
  exit 1
fi

umask 077
openssl genrsa -out "${PRIVATE_KEY}" 4096
ssh-keygen -y -f "${PRIVATE_KEY}" > "${PUBLIC_KEY}"
chmod 400 "${PRIVATE_KEY}"
chmod 644 "${PUBLIC_KEY}"
echo "Created ${PRIVATE_KEY} and ${PUBLIC_KEY}"
