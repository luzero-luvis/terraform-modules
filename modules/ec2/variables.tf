variable "name" {
  description = "Name prefix applied to all resources created by this module."
  type        = string
}

variable "environment" {
  description = "Environment name (e.g. dev, staging, prod). Applied as a mandatory tag."
  type        = string
}

variable "ami_id" {
  description = "AMI ID for the EC2 instance."
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type."
  type        = string
  default     = "t3.micro"
}

variable "subnet_id" {
  description = "Subnet ID in which to launch the instance."
  type        = string
}

variable "vpc_id" {
  description = "VPC ID — required to create the security group."
  type        = string
}

# Security
variable "allowed_ingress_rules" {
  description = "Explicit ingress rules. Empty by default (deny all inbound)."
  type = list(object({
    description = string
    from_port   = number
    to_port     = number
    protocol    = string
    cidr_blocks = list(string)
  }))
  default = []
}

# Encryption
variable "kms_key_id" {
  description = "KMS key ARN for EBS and CloudWatch log encryption. Uses AWS-managed key when null."
  type        = string
  default     = null
}

# Monitoring
variable "cpu_alarm_threshold" {
  description = "CPU utilization percentage that triggers the high-CPU alarm."
  type        = number
  default     = 80
}

variable "alarm_actions" {
  description = "List of ARNs to notify when an alarm transitions to ALARM state (e.g. SNS topic)."
  type        = list(string)
  default     = []
}

# Logging
variable "log_retention_days" {
  description = "CloudWatch log group retention in days."
  type        = number
  default     = 30
}

# Tags
variable "tags" {
  description = "Additional tags merged onto all resources."
  type        = map(string)
  default     = {}
}
