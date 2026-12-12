variable "resource_group_name" {
  description = "Name of the resource group"
  type        = string
}

variable "location" {
  description = "Azure region for the PostgreSQL server"
  type        = string
}

variable "private_endpoint_location" {
  description = "Azure region for the PostgreSQL private endpoint"
  type        = string
}

variable "server_name" {
  description = "Globally unique PostgreSQL server name"
  type        = string
}

variable "administrator_login" {
  description = "PostgreSQL administrator username"
  type        = string
}

variable "administrator_password" {
  description = "PostgreSQL administrator password"
  type        = string
  sensitive   = true
}

variable "availability_zone" {
  description = "Availability zone for the PostgreSQL server"
  type        = string
}

variable "postgresql_version" {
  description = "PostgreSQL server version"
  type        = string
}

variable "sku_name" {
  description = "SKU for the PostgreSQL server"
  type        = string
}

variable "storage_mb" {
  description = "PostgreSQL storage size in MB"
  type        = number
}

variable "backup_retention_days" {
  description = "Number of days to retain backups"
  type        = number
}

variable "geo_redundant_backup_enabled" {
  description = "Whether geo-redundant backups are enabled"
  type        = bool
}

variable "public_network_access_enabled" {
  description = "Whether public network access is enabled"
  type        = bool
}

variable "tags" {
  description = "Common project tags"
  type        = map(string)
}

variable "virtual_network_id" {
  description = "ID of the VNet for the PostgreSQL private DNS link"
  type        = string
}

variable "private_endpoint_subnet_id" {
  description = "Subnet ID used by the PostgreSQL private endpoint"
  type        = string
}

variable "private_dns_zone_name" {
  description = "Private DNS zone name for PostgreSQL"
  type        = string
  default     = "privatelink.postgres.database.azure.com"
}
