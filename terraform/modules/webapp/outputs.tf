output "id" {
  value       = azurerm_linux_web_app.main.id
  description = "Web App ID"
}

output "name" {
  value       = azurerm_linux_web_app.main.name
  description = "Web App name"
}

output "default_hostname" {
  value       = azurerm_linux_web_app.main.default_hostname
  description = "Default hostname"
}

output "principal_id" {
  value       = azurerm_linux_web_app.main.identity[0].principal_id
  description = "Managed Identity principal ID"
}

output "outbound_ip_addresses" {
  value       = azurerm_linux_web_app.main.outbound_ip_addresses
  description = "Outbound IP addresses"
}

output "app_service_plan_id" {
  value       = azurerm_service_plan.main.id
  description = "App Service Plan ID"
}