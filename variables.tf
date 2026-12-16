variable "monitor_private_link_scopes" {
  description = <<EOT
Map of monitor_private_link_scopes, attributes below
Required:
    - name
    - resource_group_name
Optional:
    - ingestion_access_mode
    - query_access_mode
    - tags
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    name                  = string
    resource_group_name   = string
    ingestion_access_mode = optional(string)
    query_access_mode     = optional(string)
    tags                  = optional(map(string))
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.monitor_private_link_scopes : (
        (length(v.name) >= 1 && length(v.name) <= 255) && (can(regex("^[a-zA-Z0-9()-_.]*[a-zA-Z0-9_-]$", v.name)))
      )
    ])
    error_message = "all of: must be between 1 and 255 characters; only allows alphanumeric characters, periods, underscores, hyphens and parenthesis and cannot end in a period"
  }
  validation {
    condition = alltrue([
      for k, v in var.monitor_private_link_scopes : (
        v.ingestion_access_mode == null || (contains(["Open", "PrivateOnly"], v.ingestion_access_mode))
      )
    ])
    error_message = "must be one of: \"Open\", \"PrivateOnly\""
  }
  validation {
    condition = alltrue([
      for k, v in var.monitor_private_link_scopes : (
        v.query_access_mode == null || (contains(["Open", "PrivateOnly"], v.query_access_mode))
      )
    ])
    error_message = "must be one of: \"Open\", \"PrivateOnly\""
  }
  validation {
    condition = alltrue([
      for k, v in var.monitor_private_link_scopes : (
        length(v.resource_group_name) <= 90
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) > 90]"
  }
  validation {
    condition = alltrue([
      for k, v in var.monitor_private_link_scopes : (
        !endswith(v.resource_group_name, ".")
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must not end with \".\"]"
  }
  validation {
    condition = alltrue([
      for k, v in var.monitor_private_link_scopes : (
        length(v.resource_group_name) != 0
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) == 0]"
  }
  validation {
    condition = alltrue([
      for k, v in var.monitor_private_link_scopes : (
        can(regex("^[-\\w._()]+$", v.resource_group_name))
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must match ^[-\\w._()]+$]"
  }
  validation {
    condition = alltrue([
      for k, v in var.monitor_private_link_scopes : (
        v.tags == null || (length(v.tags) <= 50)
      )
    ])
    error_message = "[from tags.Validate: invalid when len(value) > 50]"
  }
  # Note: 3 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

