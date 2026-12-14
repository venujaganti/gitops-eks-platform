# GitLab CI Pipeline

The root pipeline includes Terraform validation/security/plan templates,
ECR build-and-push and GitOps update fragments.

## Intended stages
1. Validate Terraform formatting and configuration.
2. Run security checks.
3. Build frontend/backend/worker images when their Dockerfiles and source exist.
4. Scan images.
5. Update the dev GitOps repository with an immutable commit tag.
6. Run a manual Terraform plan job.

## Required configuration
- GitLab OIDC ID token with audience `sts.amazonaws.com`.
- Correct AWS role ARN and exact GitLab project/branch trust conditions.
- `AWS_ACCOUNT_ID`, `AWS_ECR_PUSH_ROLE_ARN`.
- GitOps repository path and protected write token for GitOps updates.
- Docker-enabled GitLab runner for image builds.

The archive currently does not include the application Dockerfiles/source tree.
The image build job is therefore guarded by Dockerfile existence and is not a
complete application build until those files are added.

## Security
Use masked/protected variables where needed, avoid shell tracing around secrets,
scope GitOps write credentials to the GitOps repository, and protect release branches.
