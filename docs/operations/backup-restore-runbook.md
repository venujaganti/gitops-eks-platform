# Backup and Restore Runbook

1. Identify the recovery point and protected resource.
2. Confirm encryption keys, IAM permissions and restore destination.
3. Restore into an isolated or approved recovery environment.
4. Restore database-native backups and persistent data as applicable.
5. Recreate required cluster integrations, secrets and workload identities.
6. Validate data consistency and application behavior.
7. Record restore duration and gaps.

An EKS cluster backup is not a substitute for database-native backups,
external secrets recovery or a tested application-consistent recovery plan.
