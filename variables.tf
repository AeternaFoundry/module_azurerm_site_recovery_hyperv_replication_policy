variable "site_recovery_hyperv_replication_policies" {
  description = <<EOT
Map of site_recovery_hyperv_replication_policies, attributes below
Required:
    - application_consistent_snapshot_frequency_in_hours
    - name
    - recovery_point_retention_in_hours
    - recovery_vault_id
    - replication_interval_in_seconds
Optional:
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    application_consistent_snapshot_frequency_in_hours = number
    name                                               = string
    recovery_point_retention_in_hours                  = number
    recovery_vault_id                                  = string
    replication_interval_in_seconds                    = number
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.site_recovery_hyperv_replication_policies : (
        length(v.name) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.site_recovery_hyperv_replication_policies : (
        can(regex("^(/[^/]+/[^/]+)+$", v.recovery_vault_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.site_recovery_hyperv_replication_policies : (
        v.recovery_point_retention_in_hours >= 0 && v.recovery_point_retention_in_hours <= 24
      )
    ])
    error_message = "must be between 0 and 24"
  }
  validation {
    condition = alltrue([
      for k, v in var.site_recovery_hyperv_replication_policies : (
        v.application_consistent_snapshot_frequency_in_hours >= 0 && v.application_consistent_snapshot_frequency_in_hours <= 12
      )
    ])
    error_message = "must be between 0 and 12"
  }
  validation {
    condition = alltrue([
      for k, v in var.site_recovery_hyperv_replication_policies : (
        contains([30, 300], v.replication_interval_in_seconds)
      )
    ])
    error_message = "must be one of: 30, 300"
  }
}

