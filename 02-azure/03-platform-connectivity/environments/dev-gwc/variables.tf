variable "prefix" {
  description = "Deployment prefix for temporary resources"
  type        = string
  default     = ""
  nullable    = false

  validation {
    condition     = length(var.prefix) <= 5
    error_message = "The prefix must be at most 5 characters long."
  }
}
