output "vnet_id" {
  value       = azurerm_virtual_network.main.id
  description = "Virtual network ID"
}

output "vnet_name" {
  value       = azurerm_virtual_network.main.name
  description = "Virtual network name"
}

output "webapp_subnet_id" {
  value       = azurerm_subnet.webapp.id
  description = "Web App subnet ID"
}

output "private_endpoint_subnet_id" {
  value       = azurerm_subnet.private_endpoints.id
  description = "Private endpoint subnet ID"
}

output "postgresql_subnet_id" {
  value       = azurerm_subnet.postgresql.id
  description = "PostgreSQL subnet ID"
}

output "blob_dns_zone_id" {
  value       = azurerm_private_dns_zone.blob.id
  description = "Blob storage private DNS zone ID"
}

output "postgres_dns_zone_id" {
  value       = azurerm_private_dns_zone.postgres.id
  description = "PostgreSQL private DNS zone ID"
}

output "keyvault_dns_zone_id" {
  value       = azurerm_private_dns_zone.keyvault.id
  description = "Key Vault private DNS zone ID"
}

output "acr_dns_zone_id" {
  value       = azurerm_private_dns_zone.acr.id
  description = "Container Registry private DNS zone ID"
}

# Databricks NSG Association Outputs
output "dbw_public_nsg_id" {
  description = "Databricks public subnet NSG association ID"
  value       = azurerm_subnet_network_security_group_association.dbw_public.id
}

output "dbw_private_nsg_id" {
  description = "Databricks private subnet NSG association ID"
  value       = azurerm_subnet_network_security_group_association.dbw_private.id
}

# Supporting Outputs
output "dbw_public_subnet_id" {
  description = "Databricks public subnet ID"
  value       = azurerm_subnet.webapp.id
}

output "dbw_private_subnet_id" {
  description = "Databricks private subnet ID"
  value       = azurerm_subnet.private_endpoints.id
}
/* 
output "private_endpoint_subnet_id" {
  description = "Private endpoint subnet ID"
  value       = azurerm_subnet.private_endpoints.id
}

output "vnet_id" {
  description = "VNet ID"
  value       = azurerm_virtual_network.vnet.id
}
*/

# DNS Zone Outputs for Private Endpoints
output "adf_dns_zone_id" {
  description = "ADF Private DNS Zone ID"
  value       = azurerm_private_dns_zone.adf.id
}

output "dbw_ui_dns_zone_id" {
  description = "Databricks UI Private DNS Zone ID"
  value       = azurerm_private_dns_zone.dbw_ui.id
}

output "dbw_auth_dns_zone_id" {
  description = "Databricks Auth Private DNS Zone ID"
  value       = azurerm_private_dns_zone.dbw_auth.id
}