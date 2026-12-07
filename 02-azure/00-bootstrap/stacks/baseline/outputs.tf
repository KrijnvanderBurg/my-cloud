output "management_client_id" {
  description = "Client ID of the platform management application."
  value       = module.sp_pl_management.client_id
}

output "identity_client_id" {
  description = "Client ID of the platform identity application."
  value       = module.sp_pl_identity.client_id
}
