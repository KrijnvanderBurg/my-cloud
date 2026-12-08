resource "azurerm_management_group" "this" {
  name                       = join("-", compact([var.prefix, "mg-${var.name}-${var.environment}-na-${var.instance}"]))
  display_name               = join("-", compact([var.prefix, "mg-${var.name}-${var.environment}-na-${var.instance}"]))
  parent_management_group_id = var.parent_management_group_id
}
