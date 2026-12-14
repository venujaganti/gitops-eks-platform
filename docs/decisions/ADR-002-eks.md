# ADR-002: Amazon EKS

Status: Accepted

## Context
The platform requires managed Kubernetes on AWS.

## Decision
Use Amazon EKS with managed baseline nodes and separately managed add-ons.

## Consequences
The control plane, EC2 nodes, networking and supporting services create ongoing
costs. Kubernetes version and add-on compatibility must be maintained.
