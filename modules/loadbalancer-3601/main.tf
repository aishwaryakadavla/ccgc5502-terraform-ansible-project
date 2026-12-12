
resource "azurerm_public_ip" "lb" {
  name                = "${var.name_prefix}-lb-pip"
  location            = var.location
  resource_group_name = var.resource_group_name
  allocation_method   = var.public_ip_allocation_method
  sku                 = var.public_ip_sku
  zones               = var.availability_zones
  domain_name_label   = "ak3601-lb26"

  tags = var.tags
}

resource "azurerm_lb" "lb" {
  name                = "${var.name_prefix}-load-balancer"
  location            = var.location
  resource_group_name = var.resource_group_name
  sku                 = var.load_balancer_sku

  frontend_ip_configuration {
    name                 = "${var.name_prefix}-lb-frontend"
    public_ip_address_id = azurerm_public_ip.lb.id
  }

  tags = var.tags
}

resource "azurerm_lb_backend_address_pool" "backend" {
  name            = "${var.name_prefix}-lb-backend"
  loadbalancer_id = azurerm_lb.lb.id
}

resource "azurerm_lb_probe" "http" {
  name            = "${var.name_prefix}-http-probe"
  loadbalancer_id = azurerm_lb.lb.id
  protocol        = var.probe_protocol
  port            = var.probe_port
}

resource "azurerm_lb_rule" "http" {
  name                           = "${var.name_prefix}-http-rule"
  loadbalancer_id                = azurerm_lb.lb.id
  protocol                       = var.rule_protocol
  frontend_port                  = var.frontend_port
  backend_port                   = var.backend_port
  frontend_ip_configuration_name = "${var.name_prefix}-lb-frontend"
  backend_address_pool_ids       = [azurerm_lb_backend_address_pool.backend.id]
  probe_id                       = azurerm_lb_probe.http.id
}

resource "azurerm_network_interface_backend_address_pool_association" "linux" {
  for_each = var.linux_nic_ids

  network_interface_id    = each.value
  ip_configuration_name   = "internal"
  backend_address_pool_id = azurerm_lb_backend_address_pool.backend.id
}
