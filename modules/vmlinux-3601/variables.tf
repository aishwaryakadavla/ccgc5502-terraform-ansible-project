variable "resource_group_name" {
  description = "Name of the resource group"
  type        = string
}

variable "location" {
  description = "Azure region for Linux VMs"
  type        = string
}

variable "subnet_id" {
  description = "ID of the subnet for Linux VM network interfaces"
  type        = string
}

variable "vm_admin_username" {
  description = "Administrator username for Linux VMs"
  type        = string
}

variable "vm_admin_password" {
  description = "Administrator password for Linux VMs"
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

variable "vm_admin_ssh_public_key" {
  description = "SSH public key for automated Ansible access"
  type        = string
}

variable "name_prefix" {
  description = "Prefix used for Linux VM resource names"
  type        = string
}

variable "dns_label_prefix" {
  description = "Prefix used for Linux VM public DNS labels"
  type        = string
}

variable "vm_size" {
  description = "Azure Linux VM size"
  type        = string
}

variable "os_image_publisher" {
  description = "Linux operating system image publisher"
  type        = string
}

variable "os_image_offer" {
  description = "Linux operating system image offer"
  type        = string
}

variable "os_image_sku" {
  description = "Linux operating system image SKU"
  type        = string
}

variable "os_image_version" {
  description = "Linux operating system image version"
  type        = string
}

variable "os_disk_storage_type" {
  description = "Linux OS disk storage type"
  type        = string
}
