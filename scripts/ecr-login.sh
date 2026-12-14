#!/usr/bin/env bash

set -euo pipefail

: "${AWS_DEFAULT_REGION:?AWS_DEFAULT_REGION is required}"
: "${AWS_ACCOUNT_ID:?AWS_ACCOUNT_ID is required}"

REGISTRY="${AWS_ACCOUNT_ID}.dkr.ecr.${AWS_DEFAULT_REGION}.amazonaws.com"

aws sts get-caller-identity

aws ecr get-login-password \
  --region "${AWS_DEFAULT_REGION}" |
  docker login \
    --username AWS \
    --password-stdin "${REGISTRY}"

echo "Successfully authenticated with ${REGISTRY}"