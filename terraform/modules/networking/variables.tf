variable "vnet_name" {
  type        = string
  description = "Virtual network name"
}

variable "resource_group_name" {
  type        = string
  description = "Resource group name"
}

variable "location" {
  type        = string
  description = "Azure region"
}

variable "vnet_address_space" {
  type        = list(string)
  description = "VNet address space"
  default     = ["10.0.0.0/16"]
}

variable "webapp_subnet_prefix" {
  type        = string
  description = "Web App subnet prefix"
  default     = "10.0.1.0/24"
}

variable "private_endpoint_subnet_prefix" {
  type        = string
  description = "Private endpoint subnet prefix"
  default     = "10.0.2.0/24"
}

variable "postgresql_subnet_prefix" {
  type        = string
  description = "PostgreSQL subnet prefix"
  default     = "10.0.3.0/24"
}

variable "tags" {
  type        = map(string)
  description = "Resource tags"
  default     = {}
}

variable "dbw_public_subnet_cidr" {
  description = "CIDR block for Databricks public subnet"
  type        = string
  default     = "10.0.4.0/24"
}

variable "dbw_private_subnet_cidr" {
  description = "CIDR block for Databricks private subnet"
  type        = string
  default     = "10.0.5.0/24"
}

variable "private_endpoint_subnet_cidr" {
  description = "CIDR block for private endpoints subnet"
  type        = string
  default     = "10.0.6.0/24"
}