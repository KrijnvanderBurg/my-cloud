locals {
  tenant_id                  = "90d27970-b92c-43dc-9935-1ed557d8e20e"
  tenant_root_scope          = "/providers/Microsoft.Management/managementGroups/${local.tenant_id}"
  management_subscription_id = "e388ddce-c79d-4db0-8a6f-cd69b1708954"
  identity_subscription_id   = "9312c5c5-b089-4b62-bb90-0d92d421d66c"

  graph_roles = {
    application_read_write_all = "1bfefb4e-e0b5-418b-a88f-73c46d2cc8e9"
    group_read_write_all       = "62a82d76-70ea-41e2-9197-370581804d09"
    role_management_read_write = "9e3f62cf-ca93-4989-b6ce-bf83c28f9fe8"
  }
}
