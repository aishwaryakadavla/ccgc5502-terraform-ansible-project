variable "resource_group_name" {
  description = "Name of the resource group"
  type        = string
}

variable "location" {
  description = "Azure region for the Windows VM"
  type        = string
}

variable "subnet_id" {
  description = "ID of the subnet for the Windows VM"
  type        = string
}

variable "vm_admin_username" {
  description = "Administrator username for the Windows VM"
  type        = string
}

variable "vm_admin_password" {
  description = "Administrator password for the Windows VM"
  type        = string
  sensitive   = true
}

variable "storage_account_name" {
  description = "Storage account for boot diagnostics"
  type        = string
}

variable "tags" {
  description = "Common project tags"
  type        = map(string)
}

variable "name_prefix" {
  description = "Prefix used for Windows resource names"
  type        = string
}

variable "dns_label" {
  description = "DNS label for the Windows public IP"
  type        = string
}

variable "computer_name" {
  description = "Windows computer hostname"
  type        = string
}

variable "vm_size" {
  description = "Azure Windows VM size"
  type        = string
}

variable "availability_set_name" {
  description = "Name of the Windows availability set"
  type        = string
}

variable "fault_domain_count" {
  description = "Number of availability set fault domains"
  type        = number
}

variable "update_domain_count" {
  description = "Number of availability set update domains"
  type        = number
}

variable "os_disk_caching" {
  description = "Caching setting for the Windows OS disk"
  type        = string
}

variable "os_disk_storage_type" {
  description = "Storage type for the Windows OS disk"
  type        = string
}

variable "os_image_publisher" {
  description = "Windows operating system image publisher"
  type        = string
}

variable "os_image_offer" {
  description = "Windows operating system image offer"
  type        = string
}

variable "os_image_sku" {
  description = "Windows operating system image SKU"
  type        = string
}

variable "os_image_version" {
  description = "Windows operating system image version"
  type        = string
}
