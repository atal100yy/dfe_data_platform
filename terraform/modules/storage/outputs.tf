output "id" {
  value       = azurerm_storage_account.main.id
  description = "Storage account ID"
}

output "name" {
  value       = azurerm_storage_account.main.name
  description = "Storage account name"
}

output "primary_blob_endpoint" {
  value       = azurerm_storage_account.main.primary_blob_endpoint
  description = "Primary blob endpoint"
}

output "primary_dfs_endpoint" {
  value       = azurerm_storage_account.main.primary_dfs_endpoint
  description = "Primary Data Lake endpoint"
}

output "primary_access_key" {
  value       = azurerm_storage_account.main.primary_access_key
  sensitive   = true
  description = "Primary access key"
}

output "primary_connection_string" {
  value       = azurerm_storage_account.main.primary_connection_string
  sensitive   = true
  description = "Primary connection string"
}

output "ml_models_container_name" {
  value       = azurerm_storage_container.ml_models.name
  description = "ML models container name"
}

output "datasets_container_name" {
  value       = azurerm_storage_container.datasets.name
  description = "Datasets container name"
}

output "file_share_name" {
  value       = azurerm_storage_share.posit_data.name
  description = "Posit data file share name"
}