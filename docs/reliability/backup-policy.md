# Backup Policy

The current Terraform example creates an AWS Backup vault, daily plan and
selection for the configured EKS cluster ARN with a 14-day retention setting.

Before relying on it:
- Verify the required AWS Backup service role policies and EKS backup permissions.
- Confirm supported cluster authentication mode and access configuration.
- Configure restore permissions and `iam:PassRole` as required.
- Add database-native backups and validate persistent volume coverage.
- Define vault encryption, access controls and retention according to policy.
- Perform restore tests and document evidence.

Do not assume that a cluster backup alone captures every application dependency.
