output "instance_id" {
  description = "ID of the EC2 instance."
  value       = module.ec2_instance.id
}

output "private_ip" {
  description = "Private IP address of the instance."
  value       = module.ec2_instance.private_ip
}

output "public_ip" {
  description = "Public IP address of the instance (empty if in a private subnet)."
  value       = module.ec2_instance.public_ip
}

output "arn" {
  description = "ARN of the EC2 instance."
  value       = module.ec2_instance.arn
}

output "security_group_id" {
  description = "ID of the security group attached to the instance."
  value       = aws_security_group.this.id
}

output "iam_role_arn" {
  description = "ARN of the IAM role attached to the instance."
  value       = aws_iam_role.this.arn
}

output "iam_role_name" {
  description = "Name of the IAM role attached to the instance."
  value       = aws_iam_role.this.name
}

output "log_group_name" {
  description = "Name of the CloudWatch log group for this instance."
  value       = aws_cloudwatch_log_group.this.name
}
