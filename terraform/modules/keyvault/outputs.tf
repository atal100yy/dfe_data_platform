output "key_vault_id" {
  description = "The ID of the created Key Vault"
  value       = azurerm_key_vault.main.id
}

output "key_vault_name" {
  description = "The name of the created Key Vault"
  value       = azurerm_key_vault.main.name
}

output "key_vault_uri" {
  description = "The DNS name/URI of the Key Vault (used for secret access)"
  value       = azurerm_key_vault.main.vault_uri
}

output "private_endpoint_id" {
  description = "ID of the private endpoint for the Key Vault"
  value       = azurerm_private_endpoint.kv.id
}

output "private_endpoint_ip" {
  description = "Private IP address of the Key Vault private endpoint"
  value       = azurerm_private_endpoint.kv.private_service_connection[0].private_ip_address
}

output "postgres_password_secret_id" {
  description = "ID of the stored PostgreSQL password secret"
  value       = azurerm_key_vault_secret.postgres_password.id
  sensitive   = true
}

output "azure_ad_secret_id" {
  description = "ID of the stored Azure AD client secret"
  value       = azurerm_key_vault_secret.azure_ad_secret.id
  sensitive   = true
}

output "storage_key_secret_id" {
  description = "ID of the stored storage account key secret"
  value       = azurerm_key_vault_secret.storage_key.id
  sensitive   = true
}

output "terraform_role_assignment_id" {
  description = "ID of the RBAC role assignment granting Terraform (current principal) Key Vault Administrator access"
  value       = azurerm_role_assignment.terraform.id
}

output "name" {
    description = "id of the KV name"
    value = azurerm_key_vault.main.id 
}