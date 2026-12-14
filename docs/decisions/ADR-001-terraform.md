# ADR-001: Terraform

Status: Accepted

## Context
AWS infrastructure must be repeatable, reviewable and version controlled.

## Decision
Use reusable Terraform modules and environment-specific configuration.

## Consequences
Changes can be reviewed and planned before deployment. State security,
provider compatibility and module inputs/outputs require ongoing maintenance.
