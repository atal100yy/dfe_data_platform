variable "plan_name" {
  type        = string
  description = "App Service Plan name"
}

variable "app_name" {
  type        = string
  description = "Web App name"
}

variable "resource_group_name" {
  type        = string
  description = "Resource group name"
}

variable "location" {
  type        = string
  description = "Azure region"
}

variable "sku_name" {
  type        = string
  description = "App Service Plan SKU"
  default     = "P1v3"
}

variable "zone_redundant" {
  type        = bool
  description = "Enable zone redundancy"
  default     = false
}

variable "docker_image" {
  type        = string
  description = "Docker image name"
}

variable "docker_image_tag" {
  type        = string
  description = "Docker image tag"
  default     = "latest"
}

variable "docker_registry_url" {
  type        = string
  description = "Docker registry URL"
}

variable "health_check_path" {
  type        = string
  description = "Health check endpoint path"
  default     = "/__ping__"
}

variable "allowed_origins" {
  type        = list(string)
  description = "CORS allowed origins"
  default     = []
}

variable "posit_license" {
  type        = string
  description = "Posit Connect license key"
  # sensitive   = true
  default     =  "DUMMY-KEY-FOR-TESTING"

  validation {
    # Adjust regex to match the 20-char (19 with hyphens) or 16-char format
    condition     = can(regex("^[A-Z0-9-]{19,24}$", var.posit_license))
    error_message = "The posit_license_key must be an alphanumeric string with hyphens (e.g., ABCD-EFGH-IJKL-MNOP)."
  }
}

variable "postgres_host" {
  type        = string
  description = "PostgreSQL server FQDN"
}

variable "postgres_database" {
  type        = string
  description = "PostgreSQL database name"
}

variable "postgres_username" {
  type        = string
  description = "PostgreSQL username"
}

variable "postgres_password_secret_name" {
  type        = string
  description = "Key Vault secret name for PostgreSQL password"
  default     = "postgres-password"
}

variable "azure_ad_client_id" {
  type        = string
  description = "Azure AD application client ID"
}

variable "azure_ad_secret_name" {
  type        = string
  description = "Key Vault secret name for Azure AD client secret"
  default     = "azure-ad-client-secret"
}

variable "tenant_id" {
  type        = string
  description = "Azure tenant ID"
}

variable "storage_account_name" {
  type        = string
  description = "Storage account name"
}

variable "storage_account_key" {
  type        = string
  description = "Storage account key"
  sensitive   = true
}

variable "file_share_name" {
  type        = string
  description = "File share name for persistent data"
}

variable "storage_key_secret_name" {
  type        = string
  description = "Key Vault secret name for storage key"
  default     = "storage-account-key"
}

variable "key_vault_name" {
  type        = string
  description = "Key Vault name"
}

variable "app_insights_key" {
  type        = string
  description = "Application Insights instrumentation key"
  default     = ""
}

variable "app_insights_connection_string" {
  type        = string
  description = "Application Insights connection string"
  default     = ""
}

variable "environment" {
  type        = string
  description = "Environment name"
}

variable "enable_vnet_integration" {
  type        = bool
  description = "Enable VNet integration"
  default     = true
}

variable "integration_subnet_id" {
  type        = string
  description = "Subnet ID for VNet integration"
  default     = ""
}

variable "enable_autoscale" {
  type        = bool
  description = "Enable auto-scaling"
  default     = false
}

variable "autoscale_min_instances" {
  type        = number
  description = "Minimum instances for auto-scaling"
  default     = 2
}

variable "autoscale_max_instances" {
  type        = number
  description = "Maximum instances for auto-scaling"
  default     = 10
}

variable "autoscale_notification_emails" {
  type        = list(string)
  description = "Email addresses for auto-scale notifications"
  default     = []
}

variable "additional_app_settings" {
  type        = map(string)
  description = "Additional app settings"
  default     = {}
}

variable "tags" {
  type        = map(string)
  description = "Resource tags"
  default     = {}
}
