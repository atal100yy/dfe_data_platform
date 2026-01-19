terraform {
  required_version = ">= 1.6.0"
  
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 3.85"
    }
    random = {
      source  = "hashicorp/random"
      version = "~> 3.5"
    }
  }
}

# Data sources
data "azurerm_client_config" "current" {}

# Random suffix
resource "random_string" "suffix" {
  length  = 6
  special = false
  upper   = false
}

# Random password for PostgreSQL
resource "random_password" "postgres" {
  length  = 24
  special = true
}

# Resource Group
resource "azurerm_resource_group" "main" {
  name     = "rg-posit-${var.environment}"
  location = var.location
  
  tags = local.common_tags
}

# Networking
module "networking" {
  source = "../../modules/networking"
  
  vnet_name           = "vnet-posit-${var.environment}"
  resource_group_name = azurerm_resource_group.main.name
  location            = azurerm_resource_group.main.location
  vnet_address_space  = ["10.0.0.0/16"]
  
  webapp_subnet_prefix           = "10.0.1.0/24"
  private_endpoint_subnet_prefix = "10.0.2.0/24"
  postgresql_subnet_prefix       = "10.0.3.0/24"
  
  tags = local.common_tags
}

# Storage
module "storage" {
  source = "../../modules/storage"
  
  name                = "stposit${var.environment}${random_string.suffix.result}"
  resource_group_name = azurerm_resource_group.main.name
  location            = azurerm_resource_group.main.location
  replication_type    = var.environment == "prod" ? "GRS" : "LRS"
  
  enable_hierarchical_namespace = false
  file_share_quota_gb          = 100
  
  private_endpoint_subnet_id = module.networking.private_endpoint_subnet_id
  blob_dns_zone_id          = module.networking.blob_dns_zone_id
  allowed_subnet_ids        = [module.networking.webapp_subnet_id]
  
  tags = local.common_tags
}

# PostgreSQL
module "postgresql" {
  source = "../../modules/postgresql"
  
  name                = "psql-posit-${var.environment}"
  resource_group_name = azurerm_resource_group.main.name
  location            = azurerm_resource_group.main.location
  
  admin_username = "positadmin"
  admin_password = random_password.postgres.result
  
  sku_name              = var.environment == "prod" ? "GP_Standard_D2s_v3" : "B_Standard_B2s"
  storage_mb            = 32768
  backup_retention_days = var.environment == "prod" ? 35 : 7
  geo_redundant_backup  = var.environment == "prod" ? true : false
  enable_ha             = var.environment == "prod" ? true : false
  
  delegated_subnet_id = module.networking.postgresql_subnet_id
  private_dns_zone_id = module.networking.postgres_dns_zone_id
  
  tags = local.common_tags
}

# Container Registry
module "acr" {
  source = "../../modules/acr"
  
  name                = "acrposit${var.environment}${random_string.suffix.result}"
  resource_group_name = azurerm_resource_group.main.name
  location            = azurerm_resource_group.main.location
  
  private_endpoint_subnet_id = module.networking.private_endpoint_subnet_id
  acr_dns_zone_id           = module.networking.acr_dns_zone_id
  allowed_subnet_ids        = [module.networking.webapp_subnet_id]
  #allowed_subnet_ids        = module.networking.webapp_subnet_id

  tags = local.common_tags
}

# Key Vault
module "key_vault" {
  source = "../../modules/keyvault"
  
  name                = "kv-posit-${var.environment}-${random_string.suffix.result}"
  resource_group_name = azurerm_resource_group.main.name
  location            = azurerm_resource_group.main.location
  environment         = var.environment
  
  private_endpoint_subnet_id = module.networking.private_endpoint_subnet_id
  keyvault_dns_zone_id      = module.networking.keyvault_dns_zone_id
  allowed_subnet_ids        = [module.networking.webapp_subnet_id]
  
  # Secrets
  postgres_password      = random_password.postgres.result
  azure_ad_client_secret = var.azure_ad_client_secret
  storage_account_key    = module.storage.primary_access_key
  
  tags = local.common_tags
}

# Application Insights
resource "azurerm_log_analytics_workspace" "main" {
  name                = "law-posit-${var.environment}"
  location            = azurerm_resource_group.main.location
  resource_group_name = azurerm_resource_group.main.name
  sku                 = "PerGB2018"
  retention_in_days   = var.environment == "prod" ? 90 : 30
  
  tags = local.common_tags
}

resource "azurerm_application_insights" "main" {
  name                = "appi-posit-${var.environment}"
  location            = azurerm_resource_group.main.location
  resource_group_name = azurerm_resource_group.main.name
  workspace_id        = azurerm_log_analytics_workspace.main.id
  application_type    = "web"
  
  tags = local.common_tags
}

# Web App
module "web_app" {
  source = "../../modules/webapp"
  
  plan_name           = "asp-posit-${var.environment}"
  app_name            = "app-posit-${var.environment}-${random_string.suffix.result}"
  resource_group_name = azurerm_resource_group.main.name
  location            = azurerm_resource_group.main.location
  
  sku_name       = var.environment == "prod" ? "P3v3" : "P1v3"
  zone_redundant = var.environment == "prod" ? true : false
  
  docker_image        = "posit-connect"
  docker_image_tag    = var.docker_image_tag
  docker_registry_url = "https://${module.acr.login_server}"
  
  posit_license = var.posit_license
  
  postgres_host     = module.postgresql.fqdn
  postgres_database = module.postgresql.database_name
  postgres_username = "positadmin"
  
  azure_ad_client_id = var.azure_ad_client_id
  tenant_id          = data.azurerm_client_config.current.tenant_id
  
  storage_account_name = module.storage.name
  storage_account_key  = module.storage.primary_access_key
  file_share_name      = module.storage.file_share_name
  
  key_vault_name = module.key_vault.name
  
  app_insights_key               = azurerm_application_insights.main.instrumentation_key
  app_insights_connection_string = azurerm_application_insights.main.connection_string
  
  enable_vnet_integration = true
  integration_subnet_id   = module.networking.webapp_subnet_id
  
  enable_autoscale       = var.environment == "prod" ? true : false
  autoscale_min_instances = 2
  autoscale_max_instances = 10
  
  environment = var.environment
  tags        = local.common_tags
  
  depends_on = [
    module.acr,
    module.postgresql,
    module.storage,
    module.key_vault
  ]
}

# adf
module "adf" {
  source = "../../modules/adf"

  adf_name                     = "adf-${var.environment}-${random_string.suffix.result}"
  location                     = var.location
  resource_group_name          = azurerm_resource_group.main.name
  public_network_enabled       = false
  enable_private_endpoint      = true
  private_endpoint_subnet_id   = module.networking.private_endpoint_subnet_id
  #private_dns_zone_ids         = [module.networking.adf_dns_zone_id]
  private_dns_zone_ids         = [module.networking.blob_dns_zone_id]
  
  enable_managed_vnet          = true
  storage_account_id           = module.storage.id
  storage_account_name         = module.storage.name
  keyvault_id                  = module.key_vault.key_vault_id
  
  tags = local.common_tags
}

# databricks
module "databricks" {
  source = "../../modules/databricks"

  workspace_name                = "dbw-${var.environment}-${random_string.suffix.result}"
  location                      = var.location
  resource_group_name           = azurerm_resource_group.main.name
  sku                           = "premium"
  #public_network_access_enabled = false
  public_network_access_enabled = true
  no_public_ip                  = true
  vnet_id                       = module.networking.vnet_id
  private_subnet_name           = "snet-databricks-private"
  public_subnet_name            = "snet-databricks-public"
  #public_nsg_association_id     = module.networking.dbw_public_nsg_id
  #private_nsg_association_id    = module.networking.dbw_private_nsg_id
  #enable_private_endpoint       = true
  #private_endpoint_subnet_id    = module.networking.private_endpoint_subnet_id
  #ui_private_dns_zone_ids       = [module.networking.blob_dns_zone_id]
  #auth_private_dns_zone_ids     = [module.networking.keyvault_dns_zone_id]
  public_nsg_association_id     = module.networking.dbw_public_nsg_id
  private_nsg_association_id    = module.networking.dbw_private_nsg_id
  enable_private_endpoint       = true
  private_endpoint_subnet_id    = module.networking.private_endpoint_subnet_id
  ui_private_dns_zone_ids       = [module.networking.dbw_ui_dns_zone_id]
  auth_private_dns_zone_ids     = [module.networking.dbw_auth_dns_zone_id]
 
  keyvault_id                   = module.key_vault.key_vault_id

  tags = local.common_tags
}
# RBAC - Web App to Key Vault
resource "azurerm_role_assignment" "webapp_kv" {
  scope                = module.key_vault.key_vault_id
  role_definition_name = "Key Vault Secrets User"
  principal_id         = module.web_app.principal_id
}

# RBAC - Web App to Storage
resource "azurerm_role_assignment" "webapp_storage" {
  scope                = module.storage.id
  role_definition_name = "Storage Blob Data Contributor"
  principal_id         = module.web_app.principal_id
}

# RBAC - Web App to ACR
resource "azurerm_role_assignment" "webapp_acr" {
  scope                = module.acr.acr_id
  role_definition_name = "AcrPull"
  principal_id         = module.web_app.principal_id
}

# Local variables
locals {
  common_tags = {
    Environment = var.environment
    ManagedBy   = "Terraform"
    Project     = "PositConnect"
    CostCenter  = var.cost_center
  }
}
