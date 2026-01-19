resource "azurerm_databricks_workspace" "dbw" {
  name                        = var.workspace_name
  location                    = var.location
  resource_group_name         = var.resource_group_name
  sku                         = var.sku
  managed_resource_group_name = "${var.resource_group_name}-dbw-managed"

  public_network_access_enabled         = var.public_network_access_enabled
  network_security_group_rules_required = var.nsg_rules_required

  custom_parameters {
    no_public_ip                                         = var.no_public_ip
    virtual_network_id                                   = var.vnet_id
    private_subnet_name                                  = var.private_subnet_name
    public_subnet_name                                   = var.public_subnet_name
    public_subnet_network_security_group_association_id  = var.public_nsg_association_id
    private_subnet_network_security_group_association_id = var.private_nsg_association_id
    storage_account_name                                 = var.storage_account_name
  }

  tags = var.tags
}

# Private Endpoint for Databricks Workspace (UI)
resource "azurerm_private_endpoint" "dbw_ui_pe" {
  count               = var.enable_private_endpoint ? 1 : 0
  name                = "${var.workspace_name}-ui-pe"
  location            = var.location
  resource_group_name = var.resource_group_name
  subnet_id           = var.private_endpoint_subnet_id

  private_service_connection {
    name                           = "${var.workspace_name}-ui-psc"
    private_connection_resource_id = azurerm_databricks_workspace.dbw.id
    subresource_names              = ["databricks_ui_api"]
    is_manual_connection           = false
  }

  private_dns_zone_group {
    name                 = "dbw-ui-dns-group"
    private_dns_zone_ids = var.ui_private_dns_zone_ids
  }

  tags = var.tags
}

# Private Endpoint for Databricks Backend (Auth)
resource "azurerm_private_endpoint" "dbw_auth_pe" {
  count               = var.enable_private_endpoint ? 1 : 0
  name                = "${var.workspace_name}-auth-pe"
  location            = var.location
  resource_group_name = var.resource_group_name
  subnet_id           = var.private_endpoint_subnet_id

  private_service_connection {
    name                           = "${var.workspace_name}-auth-psc"
    private_connection_resource_id = azurerm_databricks_workspace.dbw.id
    subresource_names              = ["browser_authentication"]
    is_manual_connection           = false
  }

  private_dns_zone_group {
    name                 = "dbw-auth-dns-group"
    private_dns_zone_ids = var.auth_private_dns_zone_ids
  }

  tags = var.tags
}

# Key Vault Secret for PAT token (to be populated post-deployment)
resource "azurerm_key_vault_secret" "dbw_token" {
  count        = var.enable_managed_keyvault_secret ? 1 : 0
  name         = "${var.workspace_name}-pat-token"
  value        = "PLACEHOLDER-UPDATE-POST-DEPLOYMENT"
  key_vault_id = var.keyvault_id
  
  lifecycle {
    ignore_changes = [value]
  }

  tags = var.tags
}