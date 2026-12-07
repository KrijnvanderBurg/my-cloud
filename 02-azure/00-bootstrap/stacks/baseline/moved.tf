moved {
  from = azurerm_resource_group.state
  to   = module.remote_backend.azurerm_resource_group.state
}

moved {
  from = azurerm_storage_account.state
  to   = module.remote_backend.azurerm_storage_account.state
}

moved {
  from = azurerm_storage_container.state
  to   = module.remote_backend.azurerm_storage_container.state
}

moved {
  from = azuread_application.management
  to   = module.sp_pl_management.azuread_application.management
}

moved {
  from = azuread_service_principal.management
  to   = module.sp_pl_management.azuread_service_principal.management
}

moved {
  from = azuread_application_federated_identity_credential.management
  to   = module.sp_pl_management.azuread_application_federated_identity_credential.management
}

moved {
  from = azurerm_role_assignment.management_root
  to   = module.sp_pl_management.azurerm_role_assignment.management_root
}

moved {
  from = azurerm_role_assignment.management_state
  to   = module.sp_pl_management.azurerm_role_assignment.management_state
}

moved {
  from = data.azuread_service_principal.graph
  to   = module.sp_pl_identity.data.azuread_service_principal.graph
}

moved {
  from = azuread_application.identity
  to   = module.sp_pl_identity.azuread_application.identity
}

moved {
  from = azuread_service_principal.identity
  to   = module.sp_pl_identity.azuread_service_principal.identity
}

moved {
  from = azuread_application_federated_identity_credential.identity
  to   = module.sp_pl_identity.azuread_application_federated_identity_credential.identity
}

moved {
  from = azuread_app_role_assignment.identity_graph_consent
  to   = module.sp_pl_identity.azuread_app_role_assignment.identity_graph_consent
}

moved {
  from = azurerm_role_assignment.identity_root
  to   = module.sp_pl_identity.azurerm_role_assignment.identity_root
}

moved {
  from = azurerm_role_assignment.identity_subscription
  to   = module.sp_pl_identity.azurerm_role_assignment.identity_subscription
}

moved {
  from = azurerm_role_assignment.identity_state
  to   = module.sp_pl_identity.azurerm_role_assignment.identity_state
}
