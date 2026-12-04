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

  name                       = "mg-krijnvanderburg-${var.environment}-na-01"
  display_name               = "mg-krijnvanderburg-${var.environment}-na-01"
  parent_management_group_id = data.azurerm_management_group.tenant_root.id
}

# Root policy
module "POLICY_deny_delete" {
  source = "../../modules/02-policy-deny-delete"

  name                = "deny-delete-operations"
  display_name        = "Deny Delete Operations"
  management_group_id = module.MG_krijnvanderburg.id
}
