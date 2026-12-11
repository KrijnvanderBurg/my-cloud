resource "azurerm_resource_group" "state" {
  name     = "rg-tfstate-co-dev-gwc-01"
  location = "germanywestcentral"
}

resource "azurerm_storage_account" "state" {
  name                            = "sttfstatecodevgwc01"
  resource_group_name             = azurerm_resource_group.state.name
  location                        = azurerm_resource_group.state.location
  account_tier                    = "Standard"
  account_replication_type        = "LRS"
  allow_nested_items_to_be_public = false

  # lifecycle {
  #   prevent_destroy = true
  # }
}

resource "azurerm_storage_container" "state" {
  for_each = toset(["tfstate-pl-management", "tfstate-pl-identity", "tfstate-pl-connectivity", "tfstate-plz-drives"])

  name                  = each.key
  storage_account_id    = azurerm_storage_account.state.id
  container_access_type = "private"

  # lifecycle {
  #   prevent_destroy = true
  # }
}
