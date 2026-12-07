resource "azuread_application" "management" {
  display_name = "sp-pl-management-co-dev-na-01"
}

resource "azuread_service_principal" "management" {
  client_id = azuread_application.management.client_id
}

resource "azuread_application_federated_identity_credential" "management" {
  application_id = azuread_application.management.id
  display_name   = "github-dev"
  issuer         = "https://token.actions.githubusercontent.com"
  subject        = "repo:KrijnvanderBurg/my-cloud:environment:dev"
  audiences      = ["api://AzureADTokenExchange"]
}

resource "azurerm_role_assignment" "management_root" {
  for_each = toset(["Management Group Contributor", "Resource Policy Contributor", "User Access Administrator"])

  scope                = var.tenant_root_scope
  role_definition_name = each.key
  principal_id         = azuread_service_principal.management.object_id
  principal_type       = "ServicePrincipal"
}

resource "azurerm_role_assignment" "management_state" {
  scope                = var.storage_account_id
  role_definition_name = "Storage Blob Data Contributor"
  principal_id         = azuread_service_principal.management.object_id
  principal_type       = "ServicePrincipal"
}
