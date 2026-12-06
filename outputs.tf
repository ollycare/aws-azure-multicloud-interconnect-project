
output "aws_vpc_id" {
  value = aws_vpc.main.id
}

output "aws_route_table_id" {
  value = aws_route_table.public.id
}

output "aws_vgw_id" {
  value = aws_vpn_gateway.main.id
}

output "aws_dx_gateway_id" {
  value = aws_dx_gateway.main.id
}

output "aws_ec2_private_ip" {
  value = aws_instance.multicloud.private_ip
}

output "aws_ec2_public_ip" {
  value = aws_instance.multicloud.public_ip
}

output "azure_vnet_id" {
  value = azurerm_virtual_network.main.id
}

output "azure_vnet_gateway_id" {
  value = azurerm_virtual_network_gateway.main.id
}

output "azure_vm_private_ip" {
  value = azurerm_network_interface.vm.private_ip_address
}

output "azure_vm_public_ip" {
  value = azurerm_public_ip.vm.ip_address
}

output "azure_nic_name" {
  value = azurerm_network_interface.vm.name
}

output "azure_resource_group" {
  value = azurerm_resource_group.main.name
}

output "aws_network_prefix" {
  value = var.aws_vpc_cidr
}

output "azure_network_prefix" {
  value = var.azure_vnet_cidr
}

output "aws_ssh_command" {
  value = "ssh -i ~/.ssh/multicloud ec2-user@${aws_instance.multicloud.public_ip}"
}

output "azure_ssh_command" {
  value = "ssh -i ~/.ssh/multicloud azureadmin@${azurerm_public_ip.vm.ip_address}"
}
