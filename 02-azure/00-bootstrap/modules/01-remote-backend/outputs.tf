output "storage_account_id" {
  description = "Scope for granting the platform principals access to state storage."
  value       = azurerm_storage_account.state.id
}
