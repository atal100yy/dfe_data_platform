output "id" {
  description = "Databricks workspace ID"
  value       = azurerm_databricks_workspace.dbw.id
}

output "workspace_url" {
  description = "Databricks workspace URL"
  value       = azurerm_databricks_workspace.dbw.workspace_url
}

output "workspace_id" {
  description = "Databricks workspace unique ID"
  value       = azurerm_databricks_workspace.dbw.workspace_id
}

output "managed_resource_group_id" {
  description = "Managed resource group ID"
  value       = azurerm_databricks_workspace.dbw.managed_resource_group_id
}