resource "azurerm_management_group" "this" {
  name                       = join("-", compact([var.prefix, "mg-${var.name}-${var.environment}-na-${var.instance}", var.suffix]))
  display_name               = join("-", compact([var.prefix, "mg-${var.name}-${var.environment}-na-${var.instance}", var.suffix]))
  parent_management_group_id = var.parent_management_group_id
}
