resource "azurerm_log_analytics_workspace" "workspace" {
  name                = var.log_analytics_name
  location            = var.location
  resource_group_name = var.resource_group_name
  sku                 = var.log_analytics_sku
  retention_in_days   = var.log_analytics_retention_days

  tags = var.tags
}

resource "azurerm_recovery_services_vault" "vault" {
  name                = var.recovery_vault_name
  location            = var.location
  resource_group_name = var.resource_group_name
  sku                 = var.recovery_vault_sku

  storage_mode_type = var.recovery_vault_storage_mode

  tags = var.tags
}

resource "azurerm_storage_account" "diagnostics" {
  name                     = var.storage_account_name
  resource_group_name      = var.resource_group_name
  location                 = var.location
  account_tier             = var.storage_account_tier
  account_replication_type = var.storage_account_replication
  account_kind             = var.storage_account_kind

  min_tls_version                 = var.storage_min_tls_version
  allow_nested_items_to_be_public = var.allow_nested_items_to_be_public

  tags = var.tags
}
