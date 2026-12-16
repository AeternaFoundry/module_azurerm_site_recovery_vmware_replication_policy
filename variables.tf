variable "site_recovery_vmware_replication_policies" {
  description = <<EOT
Map of site_recovery_vmware_replication_policies, attributes below
Required:
    - application_consistent_snapshot_frequency_in_minutes
    - name
    - recovery_point_retention_in_minutes
    - recovery_vault_id
Optional:
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    application_consistent_snapshot_frequency_in_minutes = number
    name                                                 = string
    recovery_point_retention_in_minutes                  = number
    recovery_vault_id                                    = string
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.site_recovery_vmware_replication_policies : (
        !strcontains(v.name, "<") && !strcontains(v.name, ">") && !strcontains(v.name, "~") && !strcontains(v.name, "'") && !strcontains(v.name, ",") && !strcontains(v.name, "\"") && !strcontains(v.name, "!") && !strcontains(v.name, "@") && !strcontains(v.name, "$") && !strcontains(v.name, "^") && !strcontains(v.name, "#") && !strcontains(v.name, "_") && !strcontains(v.name, " ") && !strcontains(v.name, "(") && !strcontains(v.name, ")") && !strcontains(v.name, "{") && !strcontains(v.name, "}") && !strcontains(v.name, "[") && !strcontains(v.name, "]") && !strcontains(v.name, "|") && !strcontains(v.name, "`") && !strcontains(v.name, "+") && !strcontains(v.name, "=") && !strcontains(v.name, ";") && !strcontains(v.name, ",") && !strcontains(v.name, ".") && !strcontains(v.name, "*") && !strcontains(v.name, "%") && !strcontains(v.name, "&") && !strcontains(v.name, ":") && !strcontains(v.name, "\\") && !strcontains(v.name, "?") && !strcontains(v.name, "/")
      )
    ])
    error_message = "must not contain any of: <>~',\"!@$^#_ (){}[]|`+=;,.*%&:\\?/"
  }
  validation {
    condition = alltrue([
      for k, v in var.site_recovery_vmware_replication_policies : (
        can(regex("^(/[^/]+/[^/]+)+$", v.recovery_vault_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.site_recovery_vmware_replication_policies : (
        v.recovery_point_retention_in_minutes >= 0 && v.recovery_point_retention_in_minutes <= 21600
      )
    ])
    error_message = "must be between 0 and 21600"
  }
  validation {
    condition = alltrue([
      for k, v in var.site_recovery_vmware_replication_policies : (
        v.application_consistent_snapshot_frequency_in_minutes >= 0 && v.application_consistent_snapshot_frequency_in_minutes <= 720
      )
    ])
    error_message = "must be between 0 and 720"
  }
}

