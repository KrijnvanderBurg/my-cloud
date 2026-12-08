# Sandbox management group for development and testing
# Intentionally not protected to allow experimentation.
module "MG_sandbox" {
  source = "../../modules/01-management-group"

  prefix                     = var.prefix
  suffix                     = var.suffix
  name                       = "sandbox"
  environment                = var.environment
  parent_management_group_id = module.MG_krijnvanderburg.id
}

# Subscriptions are manually assigned to management groups
