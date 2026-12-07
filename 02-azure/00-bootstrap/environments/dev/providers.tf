terraform {
  required_version = ">= 1.13.11"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 5.16"
    }
  }
}

provider "azurerm" {
  features {}

  tenant_id           = "90d27970-b92c-43dc-9935-1ed557d8e20e"
  subscription_id     = "e388ddce-c79d-4db0-8a6f-cd69b1708954"
  storage_use_azuread = true
}
