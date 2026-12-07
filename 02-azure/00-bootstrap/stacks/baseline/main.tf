resource "azurerm_resource_group" "state" {
  name     = "rg-tfstate-co-dev-gwc-01"
  location = "germanywestcentral"
}

resource "azurerm_storage_account" "state" {
  name                            = "sttfstatecodevgwc01"
  resource_group_name             = azurerm_resource_group.state.name
  location                        = azurerm_resource_group.state.location
  account_tier                    = "Standard"
  account_replication_type        = "LRS"
  allow_nested_items_to_be_public = false

  # lifecycle {
  #   prevent_destroy = true
  # }
}

resource "azurerm_storage_container" "state" {
  for_each = toset(["tfstate-pl-management", "tfstate-pl-identity", "tfstate-pl-connectivity", "tfstate-plz-drives", ])

  name                  = each.key
  storage_account_id    = azurerm_storage_account.state.id
  container_access_type = "private"

  # lifecycle {
  #   prevent_destroy = true
  # }
}

data "azuread_service_principal" "graph" {
  client_id = "00000003-0000-0000-c000-000000000000"
}

resource "azuread_application" "management" {
  display_name = "sp-pl-management-co-dev-na-01"
}

resource "azuread_application" "identity" {
  display_name = "sp-pl-identity-co-dev-na-01"

  required_resource_access {
    resource_app_id = data.azuread_service_principal.graph.client_id

    resource_access {
      id   = var.graph_roles.application_read_write_all
      type = "Role"
    }

    resource_access {
      id   = var.graph_roles.group_read_write_all
      type = "Role"
    }

    resource_access {
      id   = var.graph_roles.role_management_read_write
      type = "Role"
    }
  }
}

resource "azuread_service_principal" "management" {
  client_id = azuread_application.management.client_id
}

resource "azuread_service_principal" "identity" {
  client_id = azuread_application.identity.client_id
}

resource "azuread_application_federated_identity_credential" "management" {
  application_id = azuread_application.management.id
  display_name   = "github-dev"
  issuer         = "https://token.actions.githubusercontent.com"
  subject        = "repo:KrijnvanderBurg/my-cloud:environment:dev"
  audiences      = ["api://AzureADTokenExchange"]
}

resource "azuread_application_federated_identity_credential" "identity" {
  application_id = azuread_application.identity.id
  display_name   = "github-dev"
  issuer         = "https://token.actions.githubusercontent.com"
  subject        = "repo:KrijnvanderBurg/my-cloud:environment:dev"
  audiences      = ["api://AzureADTokenExchange"]
}

resource "azuread_app_role_assignment" "identity_graph_consent" {
  for_each = toset(values(var.graph_roles))

  app_role_id         = each.key
  principal_object_id = azuread_service_principal.identity.object_id
  resource_object_id  = data.azuread_service_principal.graph.object_id
}

resource "azurerm_role_assignment" "management_root" {
  for_each = toset(["Management Group Contributor", "Resource Policy Contributor", "User Access Administrator"])

  scope                = var.tenant_root_scope
  role_definition_name = each.key
  principal_id         = azuread_service_principal.management.object_id
  principal_type       = "ServicePrincipal"
}

resource "azurerm_role_assignment" "identity_root" {
  scope                = var.tenant_root_scope
  role_definition_name = "User Access Administrator"
  principal_id         = azuread_service_principal.identity.object_id
  principal_type       = "ServicePrincipal"
}

resource "azurerm_role_assignment" "identity_subscription" {
  scope                = "/subscriptions/${var.identity_subscription_id}"
  role_definition_name = "Contributor"
  principal_id         = azuread_service_principal.identity.object_id
  principal_type       = "ServicePrincipal"
}

resource "azurerm_role_assignment" "management_state" {
  scope                = azurerm_storage_account.state.id
  role_definition_name = "Storage Blob Data Contributor"
  principal_id         = azuread_service_principal.management.object_id
  principal_type       = "ServicePrincipal"
}

resource "azurerm_role_assignment" "identity_state" {
  scope                = azurerm_storage_account.state.id
  role_definition_name = "Storage Blob Data Contributor"
  principal_id         = azuread_service_principal.identity.object_id
  principal_type       = "ServicePrincipal"
}
