# EKS Troubleshooting

## Pods Pending
Inspect requests, node capacity, taints, affinity, topology constraints,
PVC provisioning, Karpenter events and NodePool limits.

## ImagePullBackOff
Verify image name/tag/digest, ECR repository, node pull permissions,
architecture and network connectivity.

## CrashLoopBackOff
Inspect current and previous logs, probes, environment, secret references,
entrypoint, filesystem permissions and resource limits.

## Node NotReady
Inspect EC2 status, node IAM, CNI, subnet IP capacity, routes, security groups,
kubelet and system logs.

## Ingress failure
Inspect AWS Load Balancer Controller, subnet tags, annotations, target health,
security groups, listener and certificate configuration.
