# Deployment Runbook

## Pre-release
- Confirm environment, release owner and approval.
- Confirm image digest exists in ECR.
- Review CI test and scan results.
- Check ArgoCD repository access and application health.
- Check node capacity, quotas, probes and monitoring.
- Confirm rollback image and procedure.

## Release
- Commit the intended desired state to Git.
- Observe ArgoCD reconciliation.
- Observe Rollout steps and AnalysisRuns.
- Check application logs, ingress and service health.

## Post-release
- Run smoke tests.
- Check error rate, latency, readiness and restarts.
- Record deployed digest and release outcome.

This is a runbook only. Execute it only after deployment is explicitly authorized.
