resource "azurerm_policy_definition" "allowed_azure_regions" {
  name                = "allowed-azure-regions"
  policy_type         = "Custom"
  mode                = "All"
  display_name        = "Allowed Azure Regions"
  description         = "Denies resources outside the allowed Azure regions."
  management_group_id = var.management_group_id

  metadata = jsonencode({
    category = "General"
    version  = "1.0.0"
  })

  policy_rule = jsonencode({
    if = {
      allOf = [
        {
          field  = "location"
          exists = "true"
        },
        {
          field = "location"
          notIn = ["westeurope", "germanywestcentral"]
        },
        {
          field     = "location"
          notEquals = "global"
        }
      ]
    }
    then = {
      effect = "deny"
    }
  })
}
