output "web_app_url" {
  value = "https://${module.web_app.default_hostname}"
}

output "resource_group_name" {
  value = azurerm_resource_group.main.name
}

output "acr_login_server" {
  value = module.acr.login_server
}

output "postgres_fqdn" {
  value = module.postgresql.fqdn
}

output "storage_account_name" {
  value = module.storage.name
}

output "key_vault_name" {
  value = module.key_vault.name
}