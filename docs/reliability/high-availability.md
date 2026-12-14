# High Availability

Deploy critical workloads across at least two Availability Zones.
Use topology spread constraints, PDBs, readiness probes and bounded autoscaling.
Maintain sufficient baseline capacity for essential services.

A single NAT Gateway is a development cost optimization and a single-AZ dependency.
PDBs protect only against eligible voluntary disruptions and do not guarantee
survival of AZ failure.
