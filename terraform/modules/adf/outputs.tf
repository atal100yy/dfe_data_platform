output "id" {
  description = "ADF resource ID"
  value       = azurerm_data_factory.adf.id
}

output "name" {
  description = "ADF name"
  value       = azurerm_data_factory.adf.name
}

output "identity_principal_id" {
  description = "ADF managed identity principal ID"
  value       = azurerm_data_factory.adf.identity[0].principal_id
}

output "identity_tenant_id" {
  description = "ADF managed identity tenant ID"
  value       = azurerm_data_factory.adf.identity[0].tenant_id
}

output "integration_runtime_id" {
  description = "Azure Integration Runtime ID"
  value       = azurerm_data_factory_integration_runtime_azure.ir.id
}