output "client_id" {
  description = "Client ID of the platform management application."
  value       = azuread_application.management.client_id
}
