variable "identity_subscription_id" {
  description = "Subscription ID for platform identity in this environment."
  type        = string
}

variable "tenant_root_scope" {
  description = "Resource ID of the tenant root management group."
  type        = string
}

variable "graph_roles" {
  description = "Microsoft Graph application role IDs for the identity principal."
  type = object({
    application_read_write_all = string
    group_read_write_all       = string
    role_management_read_write = string
  })
}

variable "storage_account_id" {
  description = "Resource ID of the remote state storage account."
  type        = string
}
