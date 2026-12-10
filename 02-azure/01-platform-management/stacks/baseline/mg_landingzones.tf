# Landing zone management group for application workloads
module "MG_landingzones" {
  source = "../../modules/01-management-group"

  name                       = "landingzone"
  environment                = var.environment
  parent_management_group_id = module.MG_krijnvanderburg.id
}

# Subscriptions are manually assigned to management groups
data "azurerm_subscription" "plz_drives" {
  subscription_id = var.plz_drives_subscription_id
}
