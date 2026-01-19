variable "subscription_id" {
  type        = string
  description = "Azure subscription ID"
}

variable "environment" {
  type        = string
  description = "Environment name"
  default     = "dev"
}

variable "location" {
  type        = string
  description = "Azure region"
  default     = "uksouth"
}

variable "cost_center" {
  type        = string
  description = "Cost center for billing"
}

variable "posit_license" {
  type        = string
  description = "Posit Connect license key"
  sensitive   = true
}

variable "azure_ad_client_id" {
  type        = string
  description = "Azure AD application client ID"
  default = "b1e0ef11-2a69-413f-afb8-cd78c4ec2376"
}

variable "azure_ad_client_secret" {
  type        = string
  description = "Azure AD application client secret"
  sensitive   = true
  default     = "a4324104-bdc1-4766-b885-fd8efd93ec0b"
}

variable "docker_image_tag" {
  type        = string
  description = "Docker image tag"
  default     = "latest"
}
