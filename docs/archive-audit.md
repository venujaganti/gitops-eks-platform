# Uploaded Archive Audit – Phase 12

## Scope
Static review of the uploaded `gitops-eks-platform.zip` archive. This review
checks file inventory, YAML/JSON syntax, shell syntax, selected Terraform
module wiring, GitLab CI stage configuration and GitOps references.

## Corrections applied in this archive revision
- Added Phase 12 architecture, CI/CD, operations, reliability, security and cost docs.
- Added Mermaid architecture, GitOps, progressive-delivery and DR diagrams.
- Rewired EKS inputs to consume networking, IAM and security module outputs.
- Passed the EKS cluster name to networking and security discovery tags.
- Corrected the S3 Gateway endpoint service-region expression.
- Aligned the observability OIDC issuer output reference.
- Corrected the EC2 instance type typo and removed `prevent_destroy` from the optional EC2 instance.
- Removed the duplicate VPC CNI managed policy from the worker node role; the EKS add-on uses its dedicated role.
- Added module dependency ordering so EKS waits for IAM and security modules.
- Removed duplicate and obsolete values from the dev tfvars example.
- Aligned dev ArgoCD target revisions with the `dev` GitOps branch.
- Corrected root GitLab CI stages/includes and guarded the image build when Dockerfiles are absent.
- Updated the image-tag script to use `AWS_ACCOUNT_ID` and update all three service image references.
- Added Karpenter chart source and custom-resource permissions to the platform AppProject.
- Connected Karpenter Application manifests to the high-availability dev Kustomize entry point.

## Static checks performed
- YAML parsing: passed for all YAML/YML files in the revised archive.
- JSON parsing: passed for all JSON files in the revised archive.
- Shell syntax (`bash -n`): passed for all shell scripts.
- Terraform variable declarations: no duplicate root variable/output declarations detected.
- Dev tfvars example: no duplicate top-level assignments detected.
- Kustomize local resource paths: no missing local paths detected. The Argo Rollouts install
  reference is a remote URL containing a version placeholder and is not verified.

## Not executed
Terraform CLI, kubectl, Kustomize CLI, Helm, GitLab CI Lint and AWS API validation
were not available/executed in this review. No `terraform init`, `terraform plan`,
`terraform apply`, `kubectl apply`, Helm installation or ArgoCD sync was performed.
This is not a successful Terraform or Kubernetes validation certificate.

## Remaining blockers before a real deployment
1. Application source and `docker/frontend`, `docker/backend`, `docker/worker`
   Dockerfiles are absent. The ECR build job will not build images until these exist.
2. Replace GitLab namespace/repository placeholders, AWS account ID, role ARNs,
   cluster endpoint, EKS version, OIDC thumbprints and approved public CIDRs.
3. Complete the GitLab Terraform plan role's least-privilege read permissions.
   The current `gitlab_plan_policy_json = null` means the plan role has no AWS
   permissions from this module.
4. Complete and review the Karpenter controller IAM policy/role and node role,
   instance profile or supported node identity configuration. The EC2NodeClass
   still contains a node-role placeholder.
5. Confirm Karpenter chart version, EKS compatibility, cluster endpoint, subnet/SG
   discovery, and staged installation ordering. Install controller/CRDs before
   syncing NodePool and EC2NodeClass resources.
6. Verify AWS Backup EKS permissions, restore role/permissions, `iam:PassRole`,
   encryption and database-native backup coverage. Test restoration.
7. Confirm Prometheus Service DNS, actual application metrics and AnalysisTemplate
   PromQL queries. Confirm the Fluent Bit chart/service account and CloudWatch path.
8. Replace the Argo Rollouts installation version placeholder and validate ALB
   traffic-routing annotations against the selected controller version.
9. Staging and production are not complete Terraform/Kubernetes environments in
   this archive: only backend configuration files and partial ArgoCD app references
   are present. Their referenced overlays need to be created.
10. Confirm whether the application repository and GitOps repository are separate.
    The manifests contain a GitOps repository placeholder; use the actual repository
    topology consistently in CI and ArgoCD.
11. Populate Grafana dashboards and alert destinations, validate all AppProject
    permissions and verify all ArgoCD Applications and paths.
12. Review single-NAT development availability trade-offs and obtain a current
    AWS Pricing Calculator estimate.

## Status
The archive has received a static integration cleanup and Phase 12 documentation.
It is not production-ready and has not been deployed.
