terraform {
  backend "s3" {
    bucket  = "gitops-eks-platform-tfstate-20261211-84729"
    key     = "gitops-eks-platform/dev/terraform.tfstate"
    region  = "ap-south-1"
    encrypt      = true
    use_lockfile = true
  }
}