variable "prefix" {
  description = "Deployment prefix for temporary resources"
  type        = string
}

variable "suffix" {
  description = "Deployment suffix for temporary resources"
  type        = string
}

variable "name" {
  description = "Base name of the service principal"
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

variable "subjects" {
  description = "List of federation subjects for GitHub OIDC trust (e.g., 'repo:org/repo:ref:refs/heads/main')"
  type        = list(string)
}
