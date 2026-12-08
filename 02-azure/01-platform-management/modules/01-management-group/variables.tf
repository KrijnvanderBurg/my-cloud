variable "prefix" {
  description = "Deployment prefix for temporary resources"
  type        = string
}

variable "suffix" {
  description = "Deployment suffix for temporary resources"
  type        = string
}

variable "name" {
  description = "Base name of the management group"
  type        = string
}

variable "environment" {
  type = string
}

variable "instance" {
  description = "Two-digit instance number"
  type        = string
  default     = "01"
}

variable "parent_management_group_id" {
  description = "Parent management group ID"
  type        = string
}
