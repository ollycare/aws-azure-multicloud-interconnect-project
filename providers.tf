
provider "aws" {
  region = var.aws_region

  default_tags {
    tags = local.common_tags
  }
}

provider "azurerm" {
  features {}

  subscription_id = c9a42761-255e-4fb3-934f-fc4153d99a3b
}
