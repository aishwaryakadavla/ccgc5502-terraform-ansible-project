output "vnet_name" {
  description = "Name of the created virtual network"
  value       = azurerm_virtual_network.vnet.name
}

output "vnet_id" {
  description = "ID of the created virtual network"
  value       = azurerm_virtual_network.vnet.id
}

output "linux_subnet_name" {
  description = "Name of the Linux subnet"
  value       = var.linux_subnet_name
}

output "linux_subnet_id" {
  description = "ID of the Linux subnet"
  value       = "${azurerm_virtual_network.vnet.id}/subnets/${var.linux_subnet_name}"
}

output "windows_subnet_name" {
  description = "Name of the Windows subnet"
  value       = var.windows_subnet_name
}

output "windows_subnet_id" {
  description = "ID of the Windows subnet"
  value       = "${azurerm_virtual_network.vnet.id}/subnets/${var.windows_subnet_name}"
}

output "linux_nsg_name" {
  description = "Name of the Linux network security group"
  value       = azurerm_network_security_group.linux.name
}

output "windows_nsg_name" {
  description = "Name of the Windows network security group"
  value       = azurerm_network_security_group.windows.name
}
