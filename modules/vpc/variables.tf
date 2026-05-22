variable "name" {
  description = "Name prefix applied to all resources created by this module."
  type        = string
}

variable "environment" {
  description = "Environment name (e.g. dev, staging, prod). Applied as a mandatory tag."
  type        = string
}

variable "cidr_block" {
  description = "Primary IPv4 CIDR block for the VPC (e.g. 10.0.0.0/16)."
  type        = string
}

variable "azs" {
  description = "List of Availability Zones to deploy subnets into (e.g. [\"us-east-1a\", \"us-east-1b\"])."
  type        = list(string)
}

variable "public_subnet_cidrs" {
  description = "CIDR blocks for public subnets — one per AZ in the same order as azs."
  type        = list(string)
}

variable "private_subnet_cidrs" {
  description = "CIDR blocks for private subnets — one per AZ in the same order as azs."
  type        = list(string)
}

# NAT Gateway
variable "enable_nat_gateway" {
  description = "Create NAT Gateway(s) so private subnets can reach the internet."
  type        = bool
  default     = true
}

variable "single_nat_gateway" {
  description = "Use a single NAT Gateway across all AZs (cheaper). Set to false for one-per-AZ HA."
  type        = bool
  default     = true
}

# Logging / encryption
variable "flow_log_retention_days" {
  description = "Retention period in days for VPC Flow Logs in CloudWatch."
  type        = number
  default     = 30
}

variable "kms_key_id" {
  description = "KMS key ARN for CloudWatch log group encryption. Uses AWS-managed key when null."
  type        = string
  default     = null
}

# Tags
variable "tags" {
  description = "Additional tags merged onto all resources."
  type        = map(string)
  default     = {}
}
