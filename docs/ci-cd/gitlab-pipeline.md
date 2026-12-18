# GitLab CI Pipeline

The root pipeline validates Terraform, runs infrastructure security checks,
builds and publishes application images to ECR, promotes image references to
the GitHub `master` branch watched by Argo CD, and offers a manual Terraform
plan.

## Intended stages

1. Validate Terraform configuration and formatting.
2. Run Terraform security checks.
3. Build frontend/backend/worker images from their individual Docker contexts.
4. Publish immutable commit-SHA tags to Terraform-created ECR repositories.
5. Update the GitOps overlay in GitHub using the same commit SHA.
6. Run a manual Terraform plan using a GitLab OIDC plan role.

## Required GitLab CI/CD variables

- `AWS_ACCOUNT_ID`
- `AWS_ECR_PUSH_ROLE_ARN` – Terraform output `gitlab_ecr_push_role_arn`
- `AWS_TERRAFORM_PLAN_ROLE_ARN` – Terraform output
  `gitlab_terraform_plan_role_arn`
- `GITHUB_USERNAME`
- `GITHUB_TOKEN` – masked/protected token with repository contents write access
- `GITHUB_REPOSITORY` – `owner/repository`, for example
  `venujaganti/gitops-eks-platform`

The GitLab OIDC roles trust the exact GitLab project path and `master` branch.
A Docker-enabled GitLab runner is required for image builds.

## Promotion flow

The image job builds each image with `docker/{service}` as its context, pushes
`${CI_COMMIT_SHA}` to ECR, then the promotion job updates the three Kustomize
image references and pushes the changed overlay to GitHub `master`. Argo CD
watches that same GitHub branch.

## Security

Use protected/masked variables, avoid shell tracing around secrets, keep the
GitHub token scoped to repository contents write access, and protect `master`.
Terraform plan credentials are assumed through GitLab OIDC; no static AWS keys
are needed in CI.
