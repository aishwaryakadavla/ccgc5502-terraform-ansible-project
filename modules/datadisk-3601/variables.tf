
variable "resource_group_name" {
  description = "Name of the resource group"
  type        = string
}

variable "location" {
  description = "Azure region for the data disks"
  type        = string
}

variable "linux_vm_ids" {
  description = "IDs of the three Linux virtual machines"
  type        = map(string)
}

variable "windows_vm_id" {
  description = "ID of the Windows virtual machine"
  type        = string
}

variable "tags" {
  description = "Common project tags"
  type        = map(string)
}

variable "name_prefix" {
  description = "Prefix used for managed data disk names"
  type        = string
}

variable "disk_storage_type" {
  description = "Azure managed disk storage type"
  type        = string
}

variable "disk_size_gb" {
  description = "Size of each managed data disk in GB"
  type        = number
}

variable "disk_create_option" {
  description = "Creation option for managed data disks"
  type        = string
}

variable "disk_lun" {
  description = "Logical unit number used for disk attachments"
  type        = number
}

variable "disk_caching" {
  description = "Caching mode for data disk attachments"
  type        = string
}
