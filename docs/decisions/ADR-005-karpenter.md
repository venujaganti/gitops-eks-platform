# ADR-005: Karpenter

Status: Accepted; implementation prerequisites pending

## Context
Workload-driven node provisioning and consolidation are required.

## Decision
Use Karpenter with bounded NodePools and explicit EC2NodeClass selectors.

## Consequences
Controller IAM, node IAM, discovery tags, network reachability, disruption
settings and version compatibility must be completed before enabling it.
