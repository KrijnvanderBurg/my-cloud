
# =============================================================================
# Key Vault Resources
# =============================================================================

resource "azurerm_key_vault" "this" {
  name                          = join("-", compact([var.prefix, "kv-${var.landing_zone}-${var.environment}-${var.location_short}-${var.instance}", var.suffix]))
  resource_group_name           = azurerm_resource_group.this.name
  location                      = azurerm_resource_group.this.location
  tenant_id                     = var.tenant_id
  sku_name                      = "standard"
  soft_delete_retention_days    = 30
  purge_protection_enabled      = true
  rbac_authorization_enabled    = true
  public_network_access_enabled = false

  tags = var.tags

  # lifecycle {
  #   prevent_destroy = true
  # }
}

resource "azurerm_monitor_diagnostic_setting" "key_vault" {
  name                       = join("-", compact([var.prefix, "diag-kv-${var.landing_zone}-${var.environment}-${var.location_short}-${var.instance}", var.suffix]))
  target_resource_id         = azurerm_key_vault.this.id
  log_analytics_workspace_id = azurerm_log_analytics_workspace.this.id

  enabled_log {
    category = "AuditEvent"
  }

  enabled_log {
    category = "AzurePolicyEvaluationDetails"
  }

  enabled_metric {
    category = "AllMetrics"
  }
}
