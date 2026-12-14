# Release Management

1. Record commit SHA, image digest and release metadata.
2. Verify CI tests, security scans and ECR publication.
3. Update the dev GitOps reference.
4. Observe ArgoCD and Rollout health.
5. Promote the same digest to staging after validation.
6. Require production approval and a rollback plan.
7. Record outcome and incident details.

Do not run blue-green and canary strategies on the same Rollout object.
Database schema changes must be backward-compatible; application rollback
does not automatically reverse database migrations.
