variable "adf_name" {
  description = "Name of the Azure Data Factory"
  type        = string
}

variable "location" {
  description = "Azure region"
  type        = string
}

variable "resource_group_name" {
  description = "Resource group name"
  type        = string
}

variable "public_network_enabled" {
  description = "Enable public network access"
  type        = bool
  default     = false
}

variable "enable_private_endpoint" {
  description = "Enable private endpoint for ADF"
  type        = bool
  default     = true
}

variable "private_endpoint_subnet_id" {
  description = "Subnet ID for private endpoint"
  type        = string
  default     = null
}

variable "private_dns_zone_ids" {
  description = "Private DNS zone IDs for ADF"
  type        = list(string)
  default     = []
}

variable "enable_managed_vnet" {
  description = "Enable managed virtual network"
  type        = bool
  default     = true
}

variable "storage_account_id" {
  description = "Storage account resource ID for managed private endpoint"
  type        = string
  default     = null
}

variable "storage_account_name" {
  description = "Storage account name for linked service"
  type        = string
  default     = null
}

variable "keyvault_id" {
  description = "Key Vault resource ID"
  type        = string
  default     = null
}

variable "ir_compute_type" {
  description = "Integration Runtime compute type"
  type        = string
  default     = "General"
}

variable "ir_core_count" {
  description = "Integration Runtime core count"
  type        = number
  default     = 8
}

variable "ir_ttl_minutes" {
  description = "Integration Runtime time to live in minutes"
  type        = number
  default     = 10
}

variable "tags" {
  description = "Tags to apply to resources"
  type        = map(string)
  default     = {}
}

# Remove the nullable defaults, add explicit boolean toggles
variable "enable_managed_private_endpoint_storage" {
  description = "Enable managed private endpoint for storage"
  type        = bool
  default     = false
}


variable "enable_managed_private_endpoint_keyvault" {
  description = "Enable managed private endpoint for Key Vault"
  type        = bool
  default     = false
}

variable "enable_linked_service_storage" {
  description = "Enable linked service for storage"
  type        = bool
  default     = false
}

variable "enable_linked_service_keyvault" {
  description = "Enable linked service for Key Vault"
  type        = bool
  default     = false
}

# variable "storage_account_id" {
#   description = "Storage account resource ID for managed private endpoint"
#   type        = string
#   default     = ""
# }

# variable "keyvault_id" {
#   description = "Key Vault resource ID"
#   type        = string
#   default     = ""
# }

# variable "storage_account_name" {
#   description = "Storage account name for linked service"
#   type        = string
#   default     = ""
# }