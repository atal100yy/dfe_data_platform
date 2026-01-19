resource "azurerm_container_registry" "main" {
  name                = var.name
  resource_group_name = var.resource_group_name
  location            = var.location
  sku                 = "Premium"  # Required for private endpoints
  admin_enabled       = false      # Use Managed Identity
  
  network_rule_set {
    default_action = "Deny"
    
    #  dynamic "virtual_network" {
    #   for_each = var.allowed_subnet_ids
    #   content {
    #     action    = "Allow"
    #     subnet_id = virtual_network.value
    #   }
    # }
   }
  
  tags = var.tags
}

resource "azurerm_private_endpoint" "acr" {
  name                = "pe-${var.name}"
  location            = var.location
  resource_group_name = var.resource_group_name
  subnet_id           = var.private_endpoint_subnet_id
  
  private_service_connection {
    name                           = "psc-${var.name}"
    private_connection_resource_id = azurerm_container_registry.main.id
    is_manual_connection           = false
    subresource_names              = ["registry"]
  }
  
  private_dns_zone_group {
    name                 = "default"
    private_dns_zone_ids = [var.acr_dns_zone_id]
  }
  
  tags = var.tags
}