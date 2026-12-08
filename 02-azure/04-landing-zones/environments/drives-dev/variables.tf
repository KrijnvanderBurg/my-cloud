variable "environment" {
  description = "Resource environment (e.g. dev or pr123)"
  type        = string
  default     = "dev"
  nullable    = false
}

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

variable "suffix" {
  description = "Deployment suffix for temporary resources"
  type        = string
  default     = ""
  nullable    = false

  validation {
    condition     = length(var.suffix) <= 5
    error_message = "The suffix must be at most 5 characters long."
  }
}
