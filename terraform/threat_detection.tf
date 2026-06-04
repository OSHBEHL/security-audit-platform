resource "aws_guardduty_detector" "main" {
  enable = true
}

# Example of enabling VPC Flow Logs to stream to S3
resource "aws_flow_log" "main" {
  log_destination      = aws_s3_bucket.logs.arn
  log_destination_type = "s3"
  traffic_type         = "ALL"
  vpc_id               = var.vpc_id # This would be passed from the VPC module
}

variable "vpc_id" {
  type        = string
  description = "VPC ID for flow logs"
}
