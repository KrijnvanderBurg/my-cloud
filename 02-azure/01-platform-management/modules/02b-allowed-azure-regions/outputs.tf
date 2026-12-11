output "id" {
  description = "The ID of the policy definition"
  value       = azurerm_policy_definition.allowed_azure_regions.id
}

output "name" {
  description = "The name of the policy definition"
  value       = azurerm_policy_definition.allowed_azure_regions.name
}
