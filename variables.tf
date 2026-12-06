
variable "aws_region" {
  description = "AWS deployment region"
  type        = string
  default     = "us-east-1"
}

variable "aws_availability_zone" {
  description = "AWS workload availability zone"
  type        = string
  default     = "us-east-1a"
}

variable "aws_vpc_cidr" {
  type    = string
  default = "10.10.0.0/16"
}

variable "aws_subnet_cidr" {
  type    = string
  default = "10.10.0.0/24"
}

variable "aws_instance_type" {
  type    = string
  default = "t3.micro"
}

variable "aws_private_ip" {
  type    = string
  default = "10.10.0.160"
}

variable "aws_dx_gateway_asn" {
  type    = number
  default = 64512
}

variable "azure_subscription_id" {
  description = "c9a42761-255e-4fb3-934f-fc4153d99a3b"
  type        = string
}

variable "azure_location" {
  type    = string
  default = "eastus"
}

variable "azure_resource_group" {
  type    = string
  default = "AzureResourceGroup"
}

variable "azure_vnet_cidr" {
  type    = string
  default = "10.20.0.0/16"
}

variable "azure_subnet_cidr" {
  type    = string
  default = "10.20.0.0/24"
}

variable "azure_gateway_subnet_cidr" {
  type    = string
  default = "10.20.255.0/27"
}

variable "azure_private_ip" {
  type    = string
  default = "10.20.0.4"
}

variable "azure_vm_size" {
  type    = string
  default = "Standard_B2s"
}

variable "azure_gateway_sku" {
  type    = string
  default = "Standard"
}

variable "ssh_public_key_path" {
  description = "Path to the SSH public key"
  type        = string
  default     = "~/.ssh/multicloud.pub"
}

variable "admin_cidr" {
  description = "Trusted administrator IPv4 CIDR"
  type        = string

  validation {
    condition = (
      can(cidrnetmask(var.admin_cidr)) &&
      endswith(var.admin_cidr, "/32")
    )
    error_message = "Provide a trusted IPv4 address with /32."
  }
}

variable "environment" {
  type    = string
  default = "lab"
}
