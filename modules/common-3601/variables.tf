
variable "resource_group_name" {
  description = "Name of the resource group"
  type        = string
}

variable "location" {
  description = "Azure region for common resources"
  type        = string
}

variable "log_analytics_name" {
  description = "Name of the Log Analytics workspace"
  type        = string
}

variable "recovery_vault_name" {
  description = "Name of the Recovery Services vault"
  type        = string
}

variable "storage_account_name" {
  description = "Globally unique name of the storage account"
  type        = string
}

variable "log_analytics_sku" {
  description = "SKU for the Log Analytics workspace"
  type        = string
}

variable "log_analytics_retention_days" {
  description = "Log Analytics data retention period in days"
  type        = number
}

variable "recovery_vault_sku" {
  description = "SKU for the Recovery Services vault"
  type        = string
}

variable "recovery_vault_storage_mode" {
  description = "Storage redundancy mode for the Recovery Services vault"
  type        = string
}

variable "storage_account_tier" {
  description = "Performance tier of the storage account"
  type        = string
}

variable "storage_account_replication" {
  description = "Replication type of the storage account"
  type        = string
}

variable "storage_account_kind" {
  description = "Kind of storage account"
  type        = string
}

variable "storage_min_tls_version" {
  description = "Minimum TLS version for the storage account"
  type        = string
}

variable "allow_nested_items_to_be_public" {
  description = "Whether nested storage items may be public"
  type        = bool
}

variable "tags" {
  description = "Common project tags"
  type        = map(string)
}
