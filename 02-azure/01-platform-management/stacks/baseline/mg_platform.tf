# Platform management group
module "MG_platform" {
  source = "../../modules/01-management-group"

  name                       = "mg-platform-${var.environment}-na-01"
  display_name               = "mg-platform-${var.environment}-na-01"
  parent_management_group_id = module.MG_krijnvanderburg.id
}

# Subscriptions are manually assigned to management groups
data "azurerm_subscription" "platform_management" {
  subscription_id = var.platform_management_subscription_id
}

data "azurerm_subscription" "platform_identity" {
  subscription_id = var.platform_identity_subscription_id
}

data "azurerm_subscription" "platform_connectivity" {
  subscription_id = var.platform_connectivity_subscription_id
}
