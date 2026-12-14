# ADR-004: Argo Rollouts

Status: Accepted

## Context
Application releases need controlled progressive delivery.

## Decision
Use Argo Rollouts for blue-green and canary strategies with health analysis.

## Consequences
Each Rollout selects one strategy. Traffic routing, Prometheus queries,
approval gates and rollback behavior require environment-specific testing.
