resource "azuread_group" "this" {
  display_name       = join("-", compact([var.prefix, "sg-${var.name}-${var.environment}-na-${var.instance}", var.suffix]))
  description        = var.description
  security_enabled   = true
  assignable_to_role = var.assignable_to_role
}
