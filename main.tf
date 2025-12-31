resource "google_billing_budget" "budget" {
  billing_account = var.billing_account_id
  display_name    = "Billing Account Budget Alert"

  budget_filter {
    projects = ["projects/${var.project_id}"]
    credit_types_treatment = "INCLUDE_ALL_CREDITS"
  }

  amount {
    specified_amount {
      currency_code = "USD"
      units         = var.budget_amount 
    }
  }

  threshold_rules {
    threshold_percent = 0.5
  }

  threshold_rules {
    threshold_percent = 0.9
  }

  threshold_rules {
    threshold_percent = 1.0
    spend_basis       = "CURRENT_SPEND"
  }
    
  all_updates_rule {
    disable_default_iam_recipients = false 
    monitoring_notification_channels = [] # Can be populated if Notification Channels are created
  }
}
