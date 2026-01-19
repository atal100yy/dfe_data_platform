variable "name" {
  type        = string
  description = "PostgreSQL server name"
}

variable "resource_group_name" {
  type        = string
  description = "Resource group name"
}

variable "location" {
  type        = string
  description = "Azure region"
}

variable "admin_username" {
  type        = string
  description = "Administrator username"
  default     = "positadmin"
}

variable "admin_password" {
  type        = string
  description = "Administrator password"
  sensitive   = true
}

variable "sku_name" {
  type        = string
  description = "SKU name (e.g., B_Standard_B1ms, GP_Standard_D2s_v3)"
  default     = "B_Standard_B2s"
}

variable "postgresql_version" {
  type        = string
  description = "PostgreSQL version"
  default     = "14"
  
  validation {
    condition     = contains(["11", "12", "13", "14", "15"], var.postgresql_version)
    error_message = "PostgreSQL version must be 11, 12, 13, 14, or 15"
  }
}

variable "storage_mb" {
  type        = number
  description = "Storage size in MB"
  default     = 32768
}

variable "delegated_subnet_id" {
  type        = string
  description = "Subnet ID for PostgreSQL (must be delegated)"
}

variable "private_dns_zone_id" {
  type        = string
  description = "Private DNS zone ID for PostgreSQL"
}

variable "enable_ha" {
  type        = bool
  description = "Enable high availability"
  default     = false
}

variable "standby_availability_zone" {
  type        = string
  description = "Standby availability zone (1, 2, or 3)"
  default     = "2"
}

variable "backup_retention_days" {
  type        = number
  description = "Backup retention in days"
  default     = 7
  
  validation {
    condition     = var.backup_retention_days >= 7 && var.backup_retention_days <= 35
    error_message = "Backup retention must be between 7 and 35 days"
  }
}

variable "geo_redundant_backup" {
  type        = bool
  description = "Enable geo-redundant backup"
  default     = false
}

variable "maintenance_window_day" {
  type        = number
  description = "Maintenance window day (0=Sunday, 6=Saturday)"
  default     = 0
}

variable "maintenance_window_hour" {
  type        = number
  description = "Maintenance window start hour (0-23)"
  default     = 2
}

variable "database_name" {
  type        = string
  description = "Database name for Posit Connect"
  default     = "positconnect"
}

variable "tags" {
  type        = map(string)
  description = "Resource tags"
  default     = {}
}