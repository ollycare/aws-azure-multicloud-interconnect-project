
locals {
  common_tags = {
    Project     = "AWS-Azure-Multicloud"
    Environment = var.environment
    ManagedBy   = "Terraform"
    Purpose     = "Private-Multicloud-Connectivity"
  }
}
