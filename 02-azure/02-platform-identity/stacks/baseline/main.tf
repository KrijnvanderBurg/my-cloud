# Baseline stack: platform-identity
# Shared baseline resources are inherited by every environment. Environment-only
# resources belong in the environment root.

# No service principal for platform management or identity: this avoids
# dependency conflicts and automating identity's elevated permissions.

# Security Groups
module "sg_rbac_platform_contributors" {
  source = "../../modules/03-entra-group"

  prefix             = var.prefix
  suffix             = var.suffix
  name               = "rbac-pl-contributors"
  environment        = var.environment
  description        = "Members have Contributor access to platform subscriptions via Azure RBAC"
  assignable_to_role = false
}

# Monitoring Alerts
module "monitoring_alerts" {
  source = "../../modules/04-monitoring-alerts"

  prefix          = var.prefix
  suffix          = var.suffix
  environment     = var.environment
  location_short  = var.location_short
  location        = var.location
  subscription_id = var.pl_identity_subscription_id
  alert_email     = var.alert_email
  tags            = var.tags
}
