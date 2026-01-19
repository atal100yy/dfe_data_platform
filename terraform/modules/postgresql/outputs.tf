output "id" {
  value       = azurerm_postgresql_flexible_server.main.id
  description = "PostgreSQL server ID"
}

output "fqdn" {
  value       = azurerm_postgresql_flexible_server.main.fqdn
  description = "PostgreSQL server FQDN"
}

output "database_name" {
  value       = azurerm_postgresql_flexible_server_database.posit.name
  description = "Database name"
}

output "admin_username" {
  value       = azurerm_postgresql_flexible_server.main.administrator_login
  description = "Administrator username"
}

output "connection_string" {
  value       = "postgresql://${azurerm_postgresql_flexible_server.main.administrator_login}:${var.admin_password}@${azurerm_postgresql_flexible_server.main.fqdn}:5432/${azurerm_postgresql_flexible_server_database.posit.name}?sslmode=require"
  sensitive   = true
  description = "PostgreSQL connection string"
}