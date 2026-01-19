output "acr_id" {
  description = "The resource ID of the Azure Container Registry"
  value       = azurerm_container_registry.main.id
}

output "acr_name" {
  description = "The name of the Azure Container Registry"
  value       = azurerm_container_registry.main.name
}

output "login_server" {
  description = "The URL that can be used to log into the container registry (e.g., myacr.azurecr.io)"
  value       = azurerm_container_registry.main.login_server
}

output "private_endpoint_id" {
  description = "ID of the private endpoint for the ACR"
  value       = azurerm_private_endpoint.acr.id
}

output "private_endpoint_ip" {
  description = "Private IP address assigned to the ACR private endpoint"
  value       = azurerm_private_endpoint.acr.private_service_connection[0].private_ip_address
}

output "private_dns_zone_group_id" {
  description = "ID of the private DNS zone group associated with the private endpoint"
  value       = azurerm_private_endpoint.acr.private_dns_zone_group[0].id
}