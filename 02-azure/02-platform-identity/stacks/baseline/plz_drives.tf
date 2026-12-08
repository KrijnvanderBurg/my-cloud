# PLZ Drives: GitHub Actions service principal
module "sp_plz_drives" {
  source = "../../modules/01-service-principal-federated"

  prefix      = var.prefix
  suffix      = var.suffix
  name        = "plz-drives"
  environment = var.environment
  subjects = [
    "repo:KrijnvanderBurg/my-cloud:environment:dev"
  ]
}

# PLZ Drives: RBAC assignments
module "rbac_plz_drives" {
  source = "../../modules/02b-rbac-plz"

  principal_id                    = module.sp_plz_drives.object_id
  environment                     = var.environment
  prefix                          = var.prefix
  suffix                          = var.suffix
  plz_drives_subscription_scope   = var.plz_drives_subscription_scope
  connectivity_subscription_scope = var.pl_connectivity_subscription_scope
  tfstate_storage_account_id      = var.tfstate_storage_account_id

  depends_on = [module.sp_plz_drives]
}

resource "azurerm_role_assignment" "plz_drives_log_analytics_data_reader" {
  scope                = var.plz_drives_subscription_scope
  role_definition_name = "Log Analytics Data Reader"
  principal_id         = module.sp_plz_drives.object_id
}
