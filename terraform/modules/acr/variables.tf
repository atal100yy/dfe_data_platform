variable "name" {
  description = "Name of the Azure Container Registry (globally unique, 5-50 alphanumeric characters)"
  type        = string

  validation {
    condition     = can(regex("^[a-zA-Z0-9]{5,50}$", var.name))
    error_message = "ACR name must be 5-50 alphanumeric characters (no hyphens, underscores, etc.)."
  }
}

variable "resource_group_name" {
  description = "Name of the resource group to deploy the ACR into"
  type        = string
}

variable "location" {
  description = "Azure region where the ACR will be created"
  type        = string
}

variable "tags" {
  description = "Tags to apply to all resources"
  type        = map(string)
  default     = {}
}

variable "allowed_subnet_ids" {
  description = "List of subnet IDs allowed to access the ACR via network rules (Private Endpoint + VNet integration)"
  type        = list(string)
#  type        = map(string)
  default     = []
  #default     = {}
}

variable "private_endpoint_subnet_id" {
  description = "Subnet ID where the private endpoint for the ACR will be created"
  type        = string
}

variable "acr_dns_zone_id" {
  description = "ID of the private DNS zone for privatelink.azurecr.io (e.g., /subscriptions/.../privateDnsZones/privatelink.azurecr.io)"
  type        = string
}