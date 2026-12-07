module "baseline" {
  source = "../../stacks/baseline"

  identity_subscription_id = local.identity_subscription_id
  tenant_root_scope        = local.tenant_root_scope
  graph_roles              = local.graph_roles
}
