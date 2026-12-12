output "load_balancer_name" {
  description = "Name of the public Load Balancer"
  value       = azurerm_lb.lb.name
}

output "load_balancer_public_ip" {
  description = "Public IP address of the Load Balancer"
  value       = azurerm_public_ip.lb.ip_address
}

output "load_balancer_fqdn" {
  description = "Fully qualified domain name of the Load Balancer"
  value       = azurerm_public_ip.lb.fqdn
}
