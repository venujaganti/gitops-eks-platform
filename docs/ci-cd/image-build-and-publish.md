# Image Build and Publish

Expected ECR repositories:
- `gitops-eks-platform-dev/frontend`
- `gitops-eks-platform-dev/backend`
- `gitops-eks-platform-dev/worker`

The intended release tag is the 40-character Git commit SHA. Prefer deploying
the immutable image digest recorded by ECR rather than relying only on a mutable tag.

Before enabling the build job, add and validate:
- `docker/frontend/Dockerfile`
- `docker/backend/Dockerfile`
- `docker/worker/Dockerfile`
- Matching application source and build contexts.

The archive contains platform configuration, not those application build inputs.
