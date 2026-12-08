variable "prefix" {
  description = "Deployment prefix for temporary resources"
  type        = string
}

variable "suffix" {
  description = "Deployment suffix for temporary resources"
  type        = string
}

variable "management_group_id" {
  description = "The management group ID where the policy definition will be created"
  type        = string
}
