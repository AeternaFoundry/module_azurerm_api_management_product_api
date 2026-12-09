variable "api_management_product_apis" {
  description = <<EOT
Map of api_management_product_apis, attributes below
Required:
    - api_management_name
    - api_name
    - product_id
    - resource_group_name
Optional:
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
EOT

  type = map(object({
    api_management_name = string
    api_name            = string
    product_id          = string
    resource_group_name = string
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.api_management_product_apis : (
        can(regex("^[a-zA-Z0-9]([a-zA-Z0-9-_]{0,78}[a-zA-Z0-9])?$", v.product_id))
      )
    ])
    error_message = "[from validate.ApiManagementChildName: must match ^[a-zA-Z0-9]([a-zA-Z0-9-_]{0,78}[a-zA-Z0-9])?$]"
  }
  validation {
    condition = alltrue([
      for k, v in var.api_management_product_apis : (
        length(v.resource_group_name) <= 90
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) > 90]"
  }
  validation {
    condition = alltrue([
      for k, v in var.api_management_product_apis : (
        !endswith(v.resource_group_name, ".")
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must not end with \".\"]"
  }
  validation {
    condition = alltrue([
      for k, v in var.api_management_product_apis : (
        length(v.resource_group_name) != 0
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) == 0]"
  }
  validation {
    condition = alltrue([
      for k, v in var.api_management_product_apis : (
        can(regex("^[-\\w._()]+$", v.resource_group_name))
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must match ^[-\\w._()]+$]"
  }
  validation {
    condition = alltrue([
      for k, v in var.api_management_product_apis : (
        can(regex("^[0-9a-zA-Z-]{1,50}$", v.api_management_name))
      )
    ])
    error_message = "[from validate.ApiManagementServiceName: must match ^[0-9a-zA-Z-]{1,50}$]"
  }
  # Note: 1 additional provider-side validator is enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

