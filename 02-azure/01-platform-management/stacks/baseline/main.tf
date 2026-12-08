# Baseline stack: platform-management
# Shared baseline resources are inherited by every environment. Environment-only
# resources belong in the environment root.

# Tenant root
data "azurerm_management_group" "tenant_root" {
  name = var.tenant_id
}

# Organisational root management group
module "MG_krijnvanderburg" {
  source = "../../modules/01-management-group"

  prefix                     = var.prefix
  suffix                     = var.suffix
  name                       = "krijnvanderburg"
  environment                = var.environment
  parent_management_group_id = data.azurerm_management_group.tenant_root.id
}

# Root policy
module "POLICY_deny_delete" {
  source = "../../modules/02-policy-deny-delete"

  prefix              = var.prefix
  suffix              = var.suffix
  management_group_id = module.MG_krijnvanderburg.id
}
