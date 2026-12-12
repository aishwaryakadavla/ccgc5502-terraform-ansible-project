variable "resource_group_name" {
  description = "Name of the resource group"
  type        = string
}

variable "location" {
  description = "Azure region for the load balancer"
  type        = string
}

variable "linux_nic_ids" {
  description = "IDs of the three Linux network interfaces"
  type        = map(string)
}

variable "name_prefix" {
  description = "Prefix used for Load Balancer resource names"
  type        = string
}

variable "public_ip_allocation_method" {
  description = "Allocation method for the Load Balancer public IP"
  type        = string
}

variable "public_ip_sku" {
  description = "SKU for the Load Balancer public IP"
  type        = string
}

variable "availability_zones" {
  description = "Availability zones for the Load Balancer public IP"
  type        = list(string)
}

variable "load_balancer_sku" {
  description = "SKU for the Azure Load Balancer"
  type        = string
}

variable "probe_protocol" {
  description = "Protocol used by the Load Balancer health probe"
  type        = string
}

variable "probe_port" {
  description = "Port used by the Load Balancer health probe"
  type        = number
}

variable "rule_protocol" {
  description = "Protocol used by the Load Balancer rule"
  type        = string
}

variable "frontend_port" {
  description = "Frontend port for the Load Balancer rule"
  type        = number
}

variable "backend_port" {
  description = "Backend port for the Load Balancer rule"
  type        = number
}

variable "tags" {
  description = "Common project tags"
  type        = map(string)
}
