variable "sentinel_alert_rule_template_lookup" {
  description = <<EOT
Map of sentinel_alert_rule_template_lookup, attributes below
Required:
    - log_analytics_workspace_id
Optional:
    - display_name
    - name
    - timeouts (block):
        - read (optional)
EOT

  type = map(object({
    log_analytics_workspace_id = string
    display_name               = optional(string)
    name                       = optional(string)
    timeouts = optional(object({
      read = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.sentinel_alert_rule_template_lookup : (
        v.name == null || (length(v.name) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.sentinel_alert_rule_template_lookup : (
        v.display_name == null || (length(v.display_name) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.sentinel_alert_rule_template_lookup : (
        can(regex("^(/[^/]+/[^/]+)+$", v.log_analytics_workspace_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
}

