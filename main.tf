locals {
  common_tags = {
    Project        = "CCGC 5502 Automation Project"
    Name           = "Aishwarya.Kadavla"
    ExpirationDate = "2028-12-31"
    Environment    = "Lab"
  }
}

module "resource_group" {
  source = "./modules/rgroup-3601"

  resource_group_name = "rg-3601-project"
  location            = "eastus"
  tags                = local.common_tags
}


module "network" {
  source = "./modules/network-3601"

  resource_group_name = module.resource_group.resource_group_name
  location            = module.resource_group.resource_group_location

  vnet_name          = "3601-VNET"
  vnet_address_space = ["10.0.0.0/16"]

  linux_subnet_name             = "3601-SUBNET1"
  linux_subnet_address_prefixes = ["10.0.1.0/24"]

  windows_subnet_name             = "3601-SUBNET2"
  windows_subnet_address_prefixes = ["10.0.2.0/24"]

  linux_nsg_name   = "3601-NSG1"
  windows_nsg_name = "3601-NSG2"

  ssh_rule_name             = "Allow-SSH"
  ssh_rule_priority         = 100
  ssh_source_address_prefix = "99.234.130.158/32"

  http_rule_name             = "Allow-HTTP"
  http_rule_priority         = 130
  http_source_address_prefix = "*"

  tags = local.common_tags
}

module "common" {
  source = "./modules/common-3601"


  resource_group_name = module.resource_group.resource_group_name
  location            = module.resource_group.resource_group_location

  log_analytics_name           = "3601-law"
  log_analytics_sku            = "PerGB2018"
  log_analytics_retention_days = 30

  recovery_vault_name         = "rsv-3601-recovery-vault"
  recovery_vault_sku          = "Standard"
  recovery_vault_storage_mode = "LocallyRedundant"

  storage_account_name            = "st3601commonak26"
  storage_account_tier            = "Standard"
  storage_account_replication     = "LRS"
  storage_account_kind            = "StorageV2"
  storage_min_tls_version         = "TLS1_2"
  allow_nested_items_to_be_public = false

  tags = local.common_tags
}


module "vmlinux" {
  source = "./modules/vmlinux-3601"

  resource_group_name = module.resource_group.resource_group_name
  location            = module.resource_group.resource_group_location
  subnet_id           = module.network.linux_subnet_id

  vm_admin_username       = "azureadmin"
  vm_admin_password       = var.vm_admin_password
  vm_admin_ssh_public_key = file("${path.root}/ansible/keys/terraform_ansible_ed25519.pub")
  name_prefix             = "3601"
  dns_label_prefix        = "aish-3601"
  vm_size                 = "Standard_D2as_v4"
  os_image_publisher      = "almalinux"
  os_image_offer          = "almalinux-x86_64"
  os_image_sku            = "9-gen1"
  os_image_version        = "9.9.2026113001"
  os_disk_storage_type    = "Standard_LRS"

  storage_account_name = module.common.storage_account_name

  tags = local.common_tags
}


module "vmwindows" {
  source = "./modules/vmwindows-3601"

  resource_group_name = module.resource_group.resource_group_name
  location            = module.resource_group.resource_group_location
  subnet_id           = module.network.windows_subnet_id

  vm_admin_username = "azureadmin"
  vm_admin_password = var.vm_admin_password

  storage_account_name = module.common.storage_account_name

  name_prefix           = "3601"
  dns_label             = "ak3601-win-vm26"
  computer_name         = "WIN3601VM"
  vm_size               = "Standard_D2as_v4"
  availability_set_name = "3601-windows-as"
  fault_domain_count    = 2
  update_domain_count   = 5

  os_disk_caching      = "ReadWrite"
  os_disk_storage_type = "Standard_LRS"

  os_image_publisher = "MicrosoftWindowsServer"
  os_image_offer     = "WindowsServer"
  os_image_sku       = "2022-datacenter"
  os_image_version   = "latest"

  tags = local.common_tags
}



module "datadisk" {
  source = "./modules/datadisk-3601"

  resource_group_name = module.resource_group.resource_group_name
  location            = module.resource_group.resource_group_location

  linux_vm_ids  = module.vmlinux.linux_vm_ids
  windows_vm_id = module.vmwindows.windows_vm_id

  name_prefix        = "3601"
  disk_storage_type  = "Standard_LRS"
  disk_size_gb       = 10
  disk_create_option = "Empty"
  disk_lun           = 0
  disk_caching       = "ReadWrite"

  tags = local.common_tags
}

module "loadbalancer" {
  source = "./modules/loadbalancer-3601"

  resource_group_name = module.resource_group.resource_group_name
  location            = module.resource_group.resource_group_location

  linux_nic_ids = module.vmlinux.linux_nic_ids

  name_prefix                 = "3601"
  public_ip_allocation_method = "Static"
  public_ip_sku               = "Standard"
  availability_zones          = ["1", "2", "3"]
  load_balancer_sku           = "Standard"

  probe_protocol = "Tcp"
  probe_port     = 80

  rule_protocol = "Tcp"
  frontend_port = 80
  backend_port  = 80

  tags = local.common_tags
}

module "database" {
  source = "./modules/database-3601"

  resource_group_name       = module.resource_group.resource_group_name
  location                  = "canadacentral"
  private_endpoint_location = module.resource_group.resource_group_location

  server_name            = "psql-3601-project-ak26"
  administrator_login    = "pgadmin3601"
  administrator_password = var.vm_admin_password

  availability_zone  = "1"
  postgresql_version = "16"

  sku_name   = "B_Standard_B1ms"
  storage_mb = 32768

  backup_retention_days        = 7
  geo_redundant_backup_enabled = false

  public_network_access_enabled = true

  virtual_network_id         = module.network.vnet_id
  private_endpoint_subnet_id = module.network.linux_subnet_id
  private_dns_zone_name      = "privatelink.postgres.database.azure.com"

  tags = local.common_tags
}


resource "terraform_data" "configure_linux_vms" {
  triggers_replace = [
    filesha256("${path.root}/ansible/10023601-playbook.yml"),
    filesha256("${path.root}/ansible/ansible.cfg"),
    sha256(join("", [
      for file in sort(tolist(fileset("${path.root}/ansible/roles", "**/*.yml"))) :
      filesha256("${path.root}/ansible/roles/${file}")
    ]))
  ]

  depends_on = [
    module.vmlinux,
    module.datadisk
  ]

  provisioner "local-exec" {
    interpreter = ["/bin/bash", "-c"]

    command = <<-EOT
      set -euo pipefail

      cat > "${path.root}/ansible/inventory/hosts.ini" <<'INVENTORY'
      [linux]
      linux1 ansible_host=${module.vmlinux.linux_vm_public_ip_map["linux-1"]}
      linux2 ansible_host=${module.vmlinux.linux_vm_public_ip_map["linux-2"]}
      linux3 ansible_host=${module.vmlinux.linux_vm_public_ip_map["linux-3"]}

      [linux:vars]
      ansible_user=azureadmin
      ansible_become=true
      ansible_ssh_private_key_file=${path.root}/ansible/keys/terraform_ansible_ed25519
      INVENTORY

      export ANSIBLE_CONFIG="${path.root}/ansible/ansible.cfg"

      ansible-playbook \
        -i "${path.root}/ansible/inventory/hosts.ini" \
        "${path.root}/ansible/10023601-playbook.yml"
    EOT
  }
}
