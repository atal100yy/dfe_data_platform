variable "workspace_name" {
  description = "Name of the Databricks workspace"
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

variable "sku" {
  description = "Databricks SKU (standard, premium, trial)"
  type        = string
  default     = "premium"
}

variable "public_network_access_enabled" {
  description = "Enable public network access"
  type        = bool
  default     = false
}

variable "nsg_rules_required" {
  description = "NSG rules required setting"
  type        = string
  default     = "AllRules"
}

variable "no_public_ip" {
  description = "Disable public IP for cluster nodes"
  type        = bool
  default     = true
}

variable "vnet_id" {
  description = "VNet ID for VNet injection"
  type        = string
  default     = null
}

variable "private_subnet_name" {
  description = "Private subnet name for Databricks"
  type        = string
  default     = null
}

variable "public_subnet_name" {
  description = "Public subnet name for Databricks"
  type        = string
  default     = null
}

variable "public_nsg_association_id" {
  description = "Public NSG association ID"
  type        = string
  default     = null
}

variable "private_nsg_association_id" {
  description = "Private NSG association ID"
  type        = string
  default     = null
}

variable "storage_account_name" {
  description = "DBFS storage account name"
  type        = string
  default     = null
}

variable "enable_private_endpoint" {
  description = "Enable private endpoints"
  type        = bool
  default     = true
}

variable "private_endpoint_subnet_id" {
  description = "Subnet ID for private endpoints"
  type        = string
  default     = null
}

variable "ui_private_dns_zone_ids" {
  description = "Private DNS zone IDs for UI endpoint"
  type        = list(string)
  default     = []
}

variable "auth_private_dns_zone_ids" {
  description = "Private DNS zone IDs for auth endpoint"
  type        = list(string)
  default     = []
}

variable "keyvault_id" {
  description = "Key Vault ID for storing secrets"
  type        = string
  default     = null
}

variable "tags" {
  description = "Tags to apply to resources"
  type        = map(string)
  default     = {}
}

variable "enable_managed_keyvault_secret" {
  description = "Enable managed secret for Key Vault"
  type        = bool
  default     = false
}
