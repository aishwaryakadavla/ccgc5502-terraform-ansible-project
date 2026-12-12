# Linux NSG
resource "azurerm_network_security_group" "linux" {
  name                = var.linux_nsg_name
  location            = var.location
  resource_group_name = var.resource_group_name

  security_rule {
    name                       = var.ssh_rule_name
    priority                   = var.ssh_rule_priority
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = "22"
    source_address_prefix      = var.ssh_source_address_prefix
    destination_address_prefix = "*"
    description                = "Allow SSH from the specified source"
  }

  security_rule {
    name                       = var.http_rule_name
    priority                   = var.http_rule_priority
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = "80"
    source_address_prefix      = var.http_source_address_prefix
    destination_address_prefix = "*"
    description                = "Allow HTTP traffic"
  }

  tags = var.tags
}

# Windows NSG
resource "azurerm_network_security_group" "windows" {
  name                = var.windows_nsg_name
  location            = var.location
  resource_group_name = var.resource_group_name

  security_rule {
    name                       = "Allow-RDP"
    priority                   = 100
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = "3389"
    source_address_prefix      = var.ssh_source_address_prefix
    destination_address_prefix = "*"
    description                = "Allow RDP from the specified source"
  }

  tags = var.tags
}

# Virtual network with Linux and Windows subnets
resource "azurerm_virtual_network" "vnet" {
  name                = var.vnet_name
  address_space       = var.vnet_address_space
  location            = var.location
  resource_group_name = var.resource_group_name

  subnet = [
    {
      name                                          = var.linux_subnet_name
      address_prefixes                              = var.linux_subnet_address_prefixes
      security_group                                = azurerm_network_security_group.linux.id
      default_outbound_access_enabled               = true
      delegation                                    = []
      id                                            = null
      private_endpoint_network_policies             = "Disabled"
      private_link_service_network_policies_enabled = false
      route_table_id                                = null
      service_endpoint_policy_ids                   = []
      service_endpoints                             = []
    },
    {
      name                                          = var.windows_subnet_name
      address_prefixes                              = var.windows_subnet_address_prefixes
      security_group                                = azurerm_network_security_group.windows.id
      default_outbound_access_enabled               = true
      delegation                                    = []
      id                                            = null
      private_endpoint_network_policies             = "Disabled"
      private_link_service_network_policies_enabled = false
      route_table_id                                = null
      service_endpoint_policy_ids                   = []
      service_endpoints                             = []
    }
  ]

  tags = var.tags
}
