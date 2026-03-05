variable "aws_region" {
  description = "AWS region for the CloudWatch dashboard"
  type        = string
  default     = "eu-west-2"
}

variable "dashboard_name" {
  description = "Name of the CloudWatch dashboard"
  type        = string
  default     = "network-monitoring-dashboard"
}
