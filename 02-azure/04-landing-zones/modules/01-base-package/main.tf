# =============================================================================
# Landing Zone Module
# =============================================================================
# Creates a complete landing zone including:
# - Log Analytics workspace for centralized logging
# - Spoke VNet with peering to hub
# - Key Vault with RBAC authorization and diagnostic settings
# =============================================================================

resource "azurerm_resource_group" "this" {
  name     = join("-", compact([var.prefix, "rg-connectivity-${var.landing_zone}-${var.environment}-${var.location_short}-${var.instance}", var.suffix]))
  location = var.location

  tags = var.tags
}
