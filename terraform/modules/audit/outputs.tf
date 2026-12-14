
output "cloudtrail_name" {
  description = "CloudTrail trail name."
  value       = aws_cloudtrail.platform.name
}

output "cloudtrail_arn" {
  description = "CloudTrail ARN."
  value       = aws_cloudtrail.platform.arn
}

output "cloudtrail_bucket_name" {
  description = "CloudTrail log bucket."
  value       = aws_s3_bucket.cloudtrail.bucket
}

output "cloudtrail_bucket_arn" {
  description = "CloudTrail log bucket ARN."
  value       = aws_s3_bucket.cloudtrail.arn
}
