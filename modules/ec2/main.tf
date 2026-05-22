locals {
  common_tags = merge(
    {
      Name        = var.name
      Environment = var.environment
      ManagedBy   = "terraform"
      Module      = "ec2"
    },
    var.tags
  )
}

module "ec2_instance" {
  source  = "terraform-aws-modules/ec2-instance/aws"
  version = "~> 5.0"

  name          = var.name
  ami           = var.ami_id
  instance_type = var.instance_type
  subnet_id     = var.subnet_id

  # Use the SG and IAM profile managed by this wrapper — disable community module defaults
  create_iam_instance_profile = false
  iam_instance_profile        = aws_iam_instance_profile.this.name
  create_security_group       = false
  vpc_security_group_ids      = [aws_security_group.this.id]

  # Org defaults — not exposed to callers
  monitoring = true                  # detailed 1-minute CloudWatch metrics

  metadata_options = {
    http_endpoint               = "enabled"
    http_tokens                 = "required"   # IMDSv2 enforced — blocks SSRF credential theft
    http_put_response_hop_limit = 1
  }

  root_block_device = [
    {
      encrypted   = true
      kms_key_id  = var.kms_key_id
      volume_type = "gp3"
    }
  ]

  tags = local.common_tags
}
