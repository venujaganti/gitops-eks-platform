# EKS Architecture

## Workloads
- `frontend`: web user interface.
- `backend`: application API.
- `worker`: asynchronous background processing.

## Platform services
- `argocd`: GitOps controller.
- `monitoring`: Prometheus, Grafana and logging agents.
- `karpenter`: node provisioning controller, when configured.

## Availability
Use multiple AZs, topology spread constraints, readiness/liveness probes,
resource requests and limits, and PodDisruptionBudgets. PDBs do not protect
against involuntary failures or guarantee capacity in another AZ.

## Scaling
HPA scales workload replicas. Karpenter provisions nodes for unschedulable pods
subject to NodePool limits and EC2NodeClass selectors. Metrics Server and
complete Karpenter IAM/network prerequisites are required.

## Storage and networking
The gp3 StorageClass requires the EBS CSI driver and appropriate IAM permissions.
NetworkPolicies require a CNI implementation/configuration that enforces them.
