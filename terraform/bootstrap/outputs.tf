output "storage_account_name" {
  value       = azurerm_storage_account.tfstate.name
  description = "Storage account name for Terraform state"
}

output "container_name" {
  value       = azurerm_storage_container.tfstate.name
  description = "Container name for Terraform state"
}

output "resource_group_name" {
  value       = azurerm_resource_group.tfstate.name
  description = "Resource group name for Terraform state"
}

output "access_key" {
  value       = azurerm_storage_account.tfstate.primary_access_key
  sensitive   = true
  description = "Storage account primary access key"
}