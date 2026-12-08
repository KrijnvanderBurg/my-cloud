# =============================================================================
# Hub Network Module - Variables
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

variable "location_short" {
  description = "Short region code for resource names"
  type        = string
}

variable "instance" {
  description = "Two-digit instance number"
  type        = string
  default     = "01"
}

variable "location" {
  description = "Azure location_short for resources"
  type        = string
}

variable "address_space" {
  description = "Address space for the hub VNet"
  type        = list(string)
}

variable "azure_subnets" {
  description = "Azure-managed subnets configuration"
  type        = any
  default     = {}
}

variable "managed_subnets" {
  description = "Customer-managed subnets configuration"
  type        = any
  default     = {}
}

variable "tags" {
  description = "Tags to apply to all resources"
  type        = map(string)
  default     = {}
}
