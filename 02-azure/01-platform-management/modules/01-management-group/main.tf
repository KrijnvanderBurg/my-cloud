resource "azurerm_management_group" "this" {
  name                       = "mg-${var.name}-${var.environment}-na-${var.instance}"
  display_name               = "mg-${var.name}-${var.environment}-na-${var.instance}"
  parent_management_group_id = var.parent_management_group_id
}
