resource "azurerm_data_factory" "adf" {
  name                = var.adf_name
  location            = var.location
  resource_group_name = var.resource_group_name
  
  identity {
    type = "SystemAssigned"
  }

  public_network_enabled = var.public_network_enabled

  tags = var.tags
}

# Private Endpoint for ADF
resource "azurerm_private_endpoint" "adf_pe" {
  count               = var.enable_private_endpoint ? 1 : 0
  name                = "${var.adf_name}-pe"
  location            = var.location
  resource_group_name = var.resource_group_name
  subnet_id           = var.private_endpoint_subnet_id

  private_service_connection {
    name                           = "${var.adf_name}-psc"
    private_connection_resource_id = azurerm_data_factory.adf.id
    subresource_names              = ["dataFactory"]
    is_manual_connection           = false
  }

  private_dns_zone_group {
    name                 = "adf-dns-zone-group"
    private_dns_zone_ids = var.private_dns_zone_ids
  }

  tags = var.tags
}

# Managed Virtual Network
resource "azurerm_data_factory_managed_private_endpoint" "storage" {
#  count              = var.enable_managed_vnet && var.storage_account_id != null ? 1 : 0
  count              =  var.enable_managed_private_endpoint_storage ? 1 : 0
  name               = "storage-mpe"
  data_factory_id    = azurerm_data_factory.adf.id
  target_resource_id = var.storage_account_id
  subresource_name   = "blob"
}

resource "azurerm_data_factory_managed_private_endpoint" "keyvault" {
  count              = var.enable_managed_private_endpoint_keyvault ? 1 : 0
  name               = "keyvault-mpe"
  data_factory_id    = azurerm_data_factory.adf.id
  target_resource_id = var.keyvault_id
  subresource_name   = "vault"
}

# Linked Service - Key Vault
resource "azurerm_data_factory_linked_service_key_vault" "kv" {
  count           = var.enable_linked_service_keyvault ? 1 : 0
  name            = "ls-keyvault"
  data_factory_id = azurerm_data_factory.adf.id
  key_vault_id    = var.keyvault_id
}

# Linked Service - Storage Account
resource "azurerm_data_factory_linked_service_data_lake_storage_gen2" "storage" {
  count               = var.enable_linked_service_storage ? 1 : 0
  name                = "ls-adls"
  data_factory_id     = azurerm_data_factory.adf.id
  url                 = "https://${var.storage_account_name}.dfs.core.windows.net"
  use_managed_identity = true
}

# Integration Runtime (Self-Hosted optional)
resource "azurerm_data_factory_integration_runtime_azure" "ir" {
  name            = "${var.adf_name}-ir-azure"
  data_factory_id = azurerm_data_factory.adf.id
  location        = var.location
  
  cleanup_enabled                     = true
  virtual_network_enabled             = var.enable_managed_vnet
  compute_type                        = var.ir_compute_type
  core_count                          = var.ir_core_count
  time_to_live_min                    = var.ir_ttl_minutes
}