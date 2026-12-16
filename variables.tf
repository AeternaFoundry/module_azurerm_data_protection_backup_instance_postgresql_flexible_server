variable "data_protection_backup_instance_postgresql_flexible_servers" {
  description = <<EOT
Map of data_protection_backup_instance_postgresql_flexible_servers, attributes below
Required:
    - backup_policy_id
    - location
    - name
    - server_id
    - vault_id
Optional:
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    backup_policy_id = string
    location         = string
    name             = string
    server_id        = string
    vault_id         = string
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.data_protection_backup_instance_postgresql_flexible_servers : (
        length(v.name) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.data_protection_backup_instance_postgresql_flexible_servers : (
        length(trimspace(v.location)) > 0
      )
    ])
    error_message = "must not be empty"
  }
  # Note: 6 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

