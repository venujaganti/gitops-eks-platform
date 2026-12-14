data "aws_caller_identity" "current" {}

data "aws_partition" "current" {}

data "aws_region" "current" {}
# This module does not create public repository access.
# Same-account access is controlled through IAM policies.
#
# GitLab push permissions are attached to the existing
# GitLab deployment role in the environment configuration.