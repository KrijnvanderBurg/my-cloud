output "management_client_id" {
  description = "Client ID used by the platform management workflow."
  value       = module.baseline.management_client_id
}

output "identity_client_id" {
  description = "Client ID used by the platform identity workflow."
  value       = module.baseline.identity_client_id
}
