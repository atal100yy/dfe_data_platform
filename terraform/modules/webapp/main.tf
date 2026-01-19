# =============================================================================
# WEB APP MODULE
# Creates Azure App Service Plan and Web App for Posit Connect container
# =============================================================================

# App Service Plan
resource "azurerm_service_plan" "main" {
  name                = var.plan_name
  location            = var.location
  resource_group_name = var.resource_group_name
  os_type             = "Linux"
  sku_name            = var.sku_name
  
  # Zone redundancy for production
  zone_balancing_enabled = var.zone_redundant
  
  tags = var.tags
}

# Linux Web App for Containers
resource "azurerm_linux_web_app" "main" {
  name                = var.app_name
  location            = var.location
  resource_group_name = var.resource_group_name
  service_plan_id     = azurerm_service_plan.main.id
  
  # HTTPS only
  https_only = true
  
  # System-assigned managed identity
  identity {
    type = "SystemAssigned"
  }
  
  # Docker configuration
  site_config {
    always_on = true
    
    # Container settings
    application_stack {
      docker_image_name   = "${var.docker_image}:${var.docker_image_tag}"
      docker_registry_url = var.docker_registry_url
    }
    
    # Health check
    health_check_path                 = var.health_check_path
    health_check_eviction_time_in_min = 5
    
    # CORS (if needed)
    cors {
      allowed_origins     = var.allowed_origins
      support_credentials = false
    }
  }
  
  # Application settings
  app_settings = merge(
    {
      # Docker settings
      DOCKER_REGISTRY_SERVER_URL          = var.docker_registry_url
      DOCKER_ENABLE_CI                    = "true"
      WEBSITES_ENABLE_APP_SERVICE_STORAGE = "true"
      WEBSITES_PORT                       = "3939"
      
      # Posit Connect
      RSC_LICENSE     = var.posit_license
      CONNECT_LICENSE = var.posit_license
      
      # Database
      POSTGRES_HOST     = var.postgres_host
      POSTGRES_DB       = var.postgres_database
      POSTGRES_USER     = var.postgres_username
      POSTGRES_PASSWORD = "@Microsoft.KeyVault(VaultName=${var.key_vault_name};SecretName=${var.postgres_password_secret_name})"
      
      # Azure AD OAuth2
      AZURE_AD_CLIENT_ID     = var.azure_ad_client_id
      AZURE_AD_CLIENT_SECRET = "@Microsoft.KeyVault(VaultName=${var.key_vault_name};SecretName=${var.azure_ad_secret_name})"
      TENANT_ID              = var.tenant_id
      
      # Storage
      AZURE_STORAGE_ACCOUNT = var.storage_account_name
      AZURE_STORAGE_KEY     = "@Microsoft.KeyVault(VaultName=${var.key_vault_name};SecretName=${var.storage_key_secret_name})"
      
      # Application Insights
      APPINSIGHTS_INSTRUMENTATIONKEY        = var.app_insights_key
      APPLICATIONINSIGHTS_CONNECTION_STRING = var.app_insights_connection_string
      
      # Environment
      ENVIRONMENT = var.environment
    },
    var.additional_app_settings
  )
  
  # Connection strings
  connection_string {
    name  = "PostgreSQL"
    type  = "PostgreSQL"
    value = "postgresql://${var.postgres_username}:@Microsoft.KeyVault(VaultName=${var.key_vault_name};SecretName=${var.postgres_password_secret_name})@${var.postgres_host}:5432/${var.postgres_database}?sslmode=require"
  }
  
  # Storage mount for persistent data
  storage_account {
    name         = "positdata"
    type         = "AzureFiles"
    account_name = var.storage_account_name
    share_name   = var.file_share_name
    access_key   = var.storage_account_key
    mount_path   = "/var/lib/rstudio-connect"
  }
  
  # Logs
  logs {
    http_logs {
      file_system {
        retention_in_days = 7
        retention_in_mb   = 100
      }
    }
    
    application_logs {
      file_system_level = "Information"
    }
  }
  
  tags = var.tags
}

# VNet integration
resource "azurerm_app_service_virtual_network_swift_connection" "main" {
  count = var.enable_vnet_integration ? 1 : 0
  
  app_service_id = azurerm_linux_web_app.main.id
  subnet_id      = var.integration_subnet_id
}

# Auto-scaling rules
resource "azurerm_monitor_autoscale_setting" "main" {
  count = var.enable_autoscale ? 1 : 0
  
  name                = "autoscale-${var.app_name}"
  resource_group_name = var.resource_group_name
  location            = var.location
  target_resource_id  = azurerm_service_plan.main.id
  
  profile {
    name = "default"
    
    capacity {
      default = var.autoscale_min_instances
      minimum = var.autoscale_min_instances
      maximum = var.autoscale_max_instances
    }
    
    # Scale up on CPU
    rule {
      metric_trigger {
        metric_name        = "CpuPercentage"
        metric_resource_id = azurerm_service_plan.main.id
        time_grain         = "PT1M"
        statistic          = "Average"
        time_window        = "PT5M"
        time_aggregation   = "Average"
        operator           = "GreaterThan"
        threshold          = 75
      }
      
      scale_action {
        direction = "Increase"
        type      = "ChangeCount"
        value     = "1"
        cooldown  = "PT5M"
      }
    }
    
    # Scale down on CPU
    rule {
      metric_trigger {
        metric_name        = "CpuPercentage"
        metric_resource_id = azurerm_service_plan.main.id
        time_grain         = "PT1M"
        statistic          = "Average"
        time_window        = "PT10M"
        time_aggregation   = "Average"
        operator           = "LessThan"
        threshold          = 30
      }
      
      scale_action {
        direction = "Decrease"
        type      = "ChangeCount"
        value     = "1"
        cooldown  = "PT10M"
      }
    }
  }
  
  notification {
    email {
      send_to_subscription_administrator    = false
      send_to_subscription_co_administrator = false
      custom_emails                         = var.autoscale_notification_emails
    }
  }
}