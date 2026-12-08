# Platform Connectivity: GitHub Actions service principal
module "sp_platform_connectivity" {
  source = "../../modules/01-service-principal-federated"

  prefix      = var.prefix
  suffix      = var.suffix
  name        = "pl-connectivity"
  environment = var.environment
  subjects = [
    "repo:KrijnvanderBurg/my-cloud:environment:dev"
  ]
}

# Platform Connectivity: RBAC assignments
module "rbac_platform_connectivity" {
  source = "../../modules/02a-rbac-pl-connectivity"

  principal_id                       = module.sp_platform_connectivity.object_id
  pl_connectivity_subscription_scope = var.pl_connectivity_subscription_scope
  plz_drives_subscription_scope      = var.plz_drives_subscription_scope
  tfstate_storage_account_id         = var.tfstate_storage_account_id

  depends_on = [module.sp_platform_connectivity]
}
