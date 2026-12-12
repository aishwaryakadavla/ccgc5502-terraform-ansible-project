variable "resource_group_name" {
  description = "Resource group for network resources"
  type        = string
}

variable "location" {
  description = "Azure region"
  type        = string
}

variable "vnet_name" {
  description = "Virtual network name"
  type        = string
}

variable "vnet_address_space" {
  description = "Virtual network address space"
  type        = list(string)
}

variable "linux_subnet_name" {
  description = "Subnet for Linux VMs"
  type        = string
}

variable "linux_subnet_address_prefixes" {
  description = "Address prefixes for Linux subnet"
  type        = list(string)
}

variable "windows_subnet_name" {
  description = "Subnet for Windows VM"
  type        = string
}

variable "windows_subnet_address_prefixes" {
  description = "Address prefixes for Windows subnet"
  type        = list(string)
}

variable "linux_nsg_name" {
  description = "NSG for Linux subnet"
  type        = string
}

variable "windows_nsg_name" {
  description = "NSG for Windows subnet"
  type        = string
}

variable "ssh_rule_name" {
  type = string
}

variable "ssh_rule_priority" {
  type = number
}

variable "ssh_source_address_prefix" {
  type = string
}

variable "http_rule_name" {
  type = string
}

variable "http_rule_priority" {
  type = number
}

variable "http_source_address_prefix" {
  type = string
}

variable "tags" {
  description = "Common resource tags"
  type        = map(string)
}
