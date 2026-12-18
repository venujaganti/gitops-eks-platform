# Dev Terraform environment

Run Terraform commands from this directory:

```bash
terraform fmt -recursive
terraform init
terraform validate
terraform plan
```

Before planning, copy `terraform.tfvars.example` to `terraform.tfvars` and replace both `YOUR_PUBLIC_IP/32` values with your trusted public IPv4 CIDR. Never commit `terraform.tfvars`, PEM keys, or Terraform state.

This configuration enables the management EC2 instance and generates its PEM key during apply. The PEM is written to `keys/gitops-eks-dev.pem`; Terraform state also contains the generated private key, so protect the remote backend. No `terraform apply` has been run as part of this correction.
