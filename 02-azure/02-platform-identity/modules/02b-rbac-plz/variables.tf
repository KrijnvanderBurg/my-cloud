# =============================================================================
# Variables
# =============================================================================

variable "prefix" {
  description = "Deployment prefix for temporary resources"
  type        = string
}

variable "suffix" {
  description = "Deployment suffix for temporary resources"
  type        = string
}

variable "environment" {
  type = string
}

variable "principal_id" {
  description = "The object ID of the PLZ drives service principal"
  type        = string
}

variable "plz_drives_subscription_scope" {
  description = "The scope of the PLZ drives subscription"
  type        = string
}

variable "tfstate_storage_account_id" {
  description = "The ID of the Terraform state storage account"
  type        = string
}

variable "connectivity_subscription_scope" {
  description = "The scope of the connectivity subscription"
  type        = string
}
