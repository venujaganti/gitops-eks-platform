# Monitoring Runbook

1. Confirm Prometheus targets and rules are healthy.
2. Identify affected service, namespace and release.
3. Review Grafana application and cluster dashboards.
4. Inspect pod/node resource usage and Kubernetes events.
5. Review CloudWatch logs if Fluent Bit is configured.
6. Correlate the alert with the latest release or infrastructure change.

Every production alert should include severity, actionable description,
owner, threshold and a runbook reference.
