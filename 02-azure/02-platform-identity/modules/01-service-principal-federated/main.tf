resource "azuread_application" "this" {
  display_name = join("-", compact([var.prefix, "sp-${var.name}-on-${var.environment}-na-${var.instance}", var.suffix]))
}

resource "azuread_service_principal" "this" {
  client_id = azuread_application.this.client_id
}

resource "azuread_application_federated_identity_credential" "this" {
  for_each = { for idx, subject in var.subjects : idx => subject }

  application_id = azuread_application.this.id
  display_name   = join("-", compact([var.prefix, "github-federation-${each.key}", var.suffix]))
  issuer         = "https://token.actions.githubusercontent.com"
  subject        = each.value
  audiences      = ["api://AzureADTokenExchange"]

  # On destroy, remove the credential before deleting the service principal.
  depends_on = [azuread_service_principal.this]
}
