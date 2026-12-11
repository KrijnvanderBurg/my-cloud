module "remote_backend" {
  source = "../../modules/01-remote-backend"
}

module "sp_pl_management" {
  source = "../../modules/02-sp-pl-management"

  tenant_root_scope  = var.tenant_root_scope
  storage_account_id = module.remote_backend.storage_account_id
}

module "sp_pl_identity" {
  source = "../../modules/03-sp-pl-identity"

  tenant_root_scope        = var.tenant_root_scope
  identity_subscription_id = var.identity_subscription_id
  graph_roles              = var.graph_roles
  storage_account_id       = module.remote_backend.storage_account_id
}
