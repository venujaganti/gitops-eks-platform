resource "aws_ecr_registry_scanning_configuration" "this" {
  scan_type = "BASIC"

  rule {
    scan_frequency = var.scan_on_push ? "SCAN_ON_PUSH" : "MANUAL"

    repository_filter {
      filter      = "${var.project_name}-${var.environment}/*"
      filter_type = "WILDCARD"
    }
  }
}