variable "project_id" {
  description = "The ID of the GCP project"
  type        = string
}

variable "billing_account_id" {
  description = "The ID of the billing account to monitor"
  type        = string
}

variable "budget_amount" {
  description = "The maximum amount allowing for the budget"
  type        = string
  default     = "2"
}

variable "email_address" {
    description = "Email address to send alerts to"
    type = list(string)
    default = []
}
