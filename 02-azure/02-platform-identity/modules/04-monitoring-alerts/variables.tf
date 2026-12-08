variable "prefix" {
  description = "Deployment prefix for temporary resources"
  type        = string
}

variable "suffix" {
  description = "Deployment suffix for temporary resources"
  type        = string
}

variable "location" {
  description = "Azure region for the resource group"
  type        = string
}

variable "location_short" {
  description = "Short region code for resource names"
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

variable "subscription_id" {
  description = "Subscription ID to monitor"
  type        = string
}

variable "alert_email" {
  description = "Email address for security alerts"
  type        = string
}

variable "tags" {
  description = "Tags to apply to all resources"
  type        = map(string)
}
