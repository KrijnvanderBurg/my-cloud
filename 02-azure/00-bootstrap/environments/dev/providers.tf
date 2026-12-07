terraform {
  required_version = ">= 1.13.11"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 5.16"
    }
    azuread = {
      source  = "hashicorp/azuread"
      version = "~> 3.10"
    }
  }
}

provider "azurerm" {
  features {}

  tenant_id           = local.tenant_id
  subscription_id     = local.management_subscription_id
  storage_use_azuread = true
}

provider "azuread" {
  tenant_id = local.tenant_id
}
