# Sandbox management group for development and testing
# Intentionally not protected to allow experimentation.
module "MG_sandbox" {
  source = "../../modules/01-management-group"

  name                       = "mg-sandbox-${var.environment}-na-01"
  display_name               = "mg-sandbox-${var.environment}-na-01"
  parent_management_group_id = module.MG_krijnvanderburg.id
}

# Subscriptions are manually assigned to management groups
