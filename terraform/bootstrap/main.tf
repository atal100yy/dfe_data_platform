# =============================================================================
# TERRAFORM STATE STORAGE BOOTSTRAP
# Creates Azure Storage Account for remote Terraform state
# Run this FIRST before any other infrastructure
# =============================================================================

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

provider "azurerm" {
  features {}
  subscription_id = var.subscription_id
}

# Random suffix for globally unique names
resource "random_string" "suffix" {
  length  = 6
  special = false
  upper   = false
}

# Resource group for Terraform state
resource "azurerm_resource_group" "tfstate" {
  name     = "rg-tfstate-${var.environment}"
  location = var.location
  
  tags = {
    Environment = var.environment
    ManagedBy   = "Terraform"
    Purpose     = "TerraformState"
    Project     = "PositConnect"
  }
}

# Storage account for Terraform state
resource "azurerm_storage_account" "tfstate" {
  name                     = "sttfstate${var.environment}${random_string.suffix.result}"
  resource_group_name      = azurerm_resource_group.tfstate.name
  location                 = azurerm_resource_group.tfstate.location
  account_tier             = "Standard"
  account_replication_type = var.environment == "prod" ? "GRS" : "LRS"
  min_tls_version          = "TLS1_2"
  
  # Security
  enable_https_traffic_only       = true
  allow_nested_items_to_be_public = false
  
  # Blob properties
  blob_properties {
    versioning_enabled = true
    
    delete_retention_policy {
      days = 30
    }
    
    container_delete_retention_policy {
      days = 30
    }
  }
  
  # Network rules (lock down after initial setup)
  network_rules {
    default_action = "Allow"  # Change to "Deny" after setup
    bypass         = ["AzureServices"]
  }
  
  tags = azurerm_resource_group.tfstate.tags
}

# Container for state files
resource "azurerm_storage_container" "tfstate" {
  name                  = "tfstate"
  storage_account_name  = azurerm_storage_account.tfstate.name
  container_access_type = "private"
}

# Blob for state locking (optional but recommended)
resource "azurerm_storage_blob" "lock" {
  name                   = ".terraform.lock"
  storage_account_name   = azurerm_storage_account.tfstate.name
  storage_container_name = azurerm_storage_container.tfstate.name
  type                   = "Block"
  source_content         = "locked"
}
