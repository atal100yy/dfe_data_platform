variable "name" {
  description = "Name of the Key Vault (must be globally unique)"
  type        = string
}

variable "location" {
  description = "Azure region where the Key Vault will be created"
  type        = string
}

variable "resource_group_name" {
  description = "Name of the resource group to deploy the Key Vault into"
  type        = string
}

variable "environment" {
  description = "Environment name (dev, test, prod, etc.) – affects purge protection"
  type        = string
  default     = "dev"

  validation {
    condition     = contains(["dev", "test", "staging", "prod"], var.environment)
    error_message = "Environment must be one of: dev, test, staging, prod."
  }
}

variable "sku_name" {
  description = "SKU of the Key Vault (standard or premium)"
  type        = string
  default     = "standard"

  validation {
    condition     = contains(["standard", "premium"], var.sku_name)
    error_message = "SKU must be 'standard' or 'premium'."
  }
}

variable "tags" {
  description = "Tags to apply to all resources"
  type        = map(string)
  default     = {}
}

variable "allowed_subnet_ids" {
  description = "List of subnet IDs allowed to access the Key Vault (for network ACLs)"
  type        = list(string)
  default     = []
}

variable "private_endpoint_subnet_id" {
  description = "Subnet ID where the private endpoint for the Key Vault will be created"
  type        = string
}

variable "keyvault_dns_zone_id" {
  description = "ID of the private DNS zone for privatelink.vaultcore.azure.net"
  type        = string
}

variable "postgres_password" {
  description = "PostgreSQL admin password to store in Key Vault"
  type        = string
  sensitive   = true
}

variable "azure_ad_client_secret" {
  description = "Azure AD application client secret to store in Key Vault"
  type        = string
  sensitive   = true
}

variable "storage_account_key" {
  description = "Storage account access key to store in Key Vault"
  type        = string
  sensitive   = true
}