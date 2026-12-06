
resource "azurerm_resource_group" "main" {
  name     = var.azure_resource_group
  location = var.azure_location
  tags     = local.common_tags
}

resource "azurerm_virtual_network" "main" {
  name                = "azure-vnet"
  location            = azurerm_resource_group.main.location
  resource_group_name = azurerm_resource_group.main.name
  address_space       = [var.azure_vnet_cidr]
  tags                = local.common_tags
}

resource "azurerm_subnet" "workload" {
  name                 = "azure-workload-subnet"
  resource_group_name  = azurerm_resource_group.main.name
  virtual_network_name = azurerm_virtual_network.main.name
  address_prefixes     = [var.azure_subnet_cidr]
}

resource "azurerm_subnet" "gateway" {
  name                 = "GatewaySubnet"
  resource_group_name  = azurerm_resource_group.main.name
  virtual_network_name = azurerm_virtual_network.main.name
  address_prefixes     = [var.azure_gateway_subnet_cidr]
}

resource "azurerm_network_security_group" "multicloud" {
  name                = "azure-multicloud-nsg"
  location            = azurerm_resource_group.main.location
  resource_group_name = azurerm_resource_group.main.name
  tags                = local.common_tags
}

resource "azurerm_network_security_rule" "aws_icmp" {
  name                        = "Allow-AWS-ICMP"
  priority                    = 100
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "Icmp"
  source_port_range           = "*"
  destination_port_range      = "*"
  source_address_prefix       = var.aws_vpc_cidr
  destination_address_prefix  = "*"
  resource_group_name         = azurerm_resource_group.main.name

  network_security_group_name = (
    azurerm_network_security_group.multicloud.name
  )
}

resource "azurerm_network_security_rule" "admin_ssh" {
  name                        = "Allow-Admin-SSH"
  priority                    = 110
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "Tcp"
  source_port_range           = "*"
  destination_port_range      = "22"
  source_address_prefix       = var.admin_cidr
  destination_address_prefix  = "*"
  resource_group_name         = azurerm_resource_group.main.name

  network_security_group_name = (
    azurerm_network_security_group.multicloud.name
  )
}

resource "azurerm_subnet_network_security_group_association" "workload" {
  subnet_id = azurerm_subnet.workload.id

  network_security_group_id = (
    azurerm_network_security_group.multicloud.id
  )
}
