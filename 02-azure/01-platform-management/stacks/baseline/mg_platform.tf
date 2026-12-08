# Platform management group
module "MG_platform" {
  source = "../../modules/01-management-group"

  prefix                     = var.prefix
  suffix                     = var.suffix
  name                       = "platform"
  environment                = var.environment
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
