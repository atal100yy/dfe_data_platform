variable "name" {
  type        = string
  description = "Storage account name (3-24 lowercase letters/numbers)"
  
  validation {
    condition     = can(regex("^[a-z0-9]{3,24}$", var.name))
    error_message = "Storage account name must be 3-24 lowercase letters/numbers"
  }
}

variable "resource_group_name" {
  type        = string
  description = "Resource group name"
}

variable "location" {
  type        = string
  description = "Azure region"
}

variable "replication_type" {
  type        = string
  description = "Storage replication type"
  default     = "LRS"
  
  validation {
    condition     = contains(["LRS", "GRS", "RAGRS", "ZRS"], var.replication_type)
    error_message = "Invalid replication type"
  }
}

variable "enable_hierarchical_namespace" {
  type        = bool
  description = "Enable Data Lake Gen2 hierarchical namespace"
  default     = false
}

variable "file_share_quota_gb" {
  type        = number
  description = "File share quota in GB"
  default     = 100
}

variable "private_endpoint_subnet_id" {
  type        = string
  description = "Private endpoint subnet ID"
}

variable "blob_dns_zone_id" {
  type        = string
  description = "Blob private DNS zone ID"
}

variable "allowed_subnet_ids" {
  type        = list(string)
  description = "Subnets allowed to access storage"
  default     = []
}

variable "tags" {
  type        = map(string)
  description = "Resource tags"
  default     = {}
}