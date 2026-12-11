output "client_id" {
  description = "Client ID of the platform identity application."
  value       = azuread_application.identity.client_id
}
