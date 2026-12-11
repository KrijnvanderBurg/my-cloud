# Baseline stack: platform-management
# Shared baseline resources are inherited by every environment. Environment-only
# resources belong in the environment root.

# Tenant root
data "azurerm_management_group" "tenant_root" {
  name = var.tenant_id
}

# Organisational root management group
module "MG_root" {
  source = "../../modules/01-management-group"

  name                       = "krijnvanderburg"
  environment                = var.environment
  parent_management_group_id = data.azurerm_management_group.tenant_root.id
}

# Root policy
module "POLICY_deny_delete" {
  source = "../../modules/02a-policy-deny-delete"

  management_group_id = module.MG_root.id
}

resource "azurerm_management_group_policy_assignment" "deny_delete" {
  name                 = "deny-delete"
  display_name         = "Deny Delete"
  description          = "Prevents deletion of resources under the organizational root management group."
  policy_definition_id = module.POLICY_deny_delete.id
  management_group_id  = module.MG_root.id
  enforce              = true
}

module "POLICY_allowed_azure_regions" {
  source = "../../modules/02b-allowed-azure-regions"

  management_group_id = module.MG_root.id
}

resource "azurerm_management_group_policy_assignment" "allowed_azure_regions" {
  name                 = "allowed-azure-regions"
  display_name         = "Allowed Azure Regions"
  description          = "Restricts resource locations under the organizational root management group."
  policy_definition_id = module.POLICY_allowed_azure_regions.id
  management_group_id  = module.MG_root.id
  enforce              = true
}
