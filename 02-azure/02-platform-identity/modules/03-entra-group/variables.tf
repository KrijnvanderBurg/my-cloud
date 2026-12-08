variable "prefix" {
  description = "Deployment prefix for temporary resources"
  type        = string
}

variable "suffix" {
  description = "Deployment suffix for temporary resources"
  type        = string
}

variable "name" {
  description = "Base name of the security group"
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

variable "description" {
  description = "The description for the security group"
  type        = string
}

variable "assignable_to_role" {
  description = "Whether the group can be assigned to an Entra ID role (cannot be changed after creation)"
  type        = bool
  default     = false
}
