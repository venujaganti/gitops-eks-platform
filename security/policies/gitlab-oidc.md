
# GitLab OIDC Security

GitLab CI/CD authenticates through AWS OIDC.

Requirements:
1. Use sts.amazonaws.com as audience.
2. Restrict trust to the exact GitLab project path.
3. Restrict deployment to a protected branch.
4. Separate plan and deploy roles.
5. Do not store long-lived AWS access keys.
6. Restrict deployment permissions.
7. Require manual approval for production deployment.
8. Protect GitLab CI/CD variables and artifacts.
