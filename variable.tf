
variable "environment" {
  description = "Environment name"
  type        = string
}

variable "key_vaults" {
  description = "Azure Key Vault configurations"

  type = map(object({

    name                = string
    resource_group_name = string
     location               = string
    tenant_id           = string

    sku_name = optional(string, "standard")

    rbac_authorization_enabled = optional(bool, true)

    public_network_access_enabled = optional(bool, false)

    soft_delete_retention_days = optional(number, 90)

    purge_protection_enabled = optional(bool, true)

    enabled_for_disk_encryption = optional(bool, false)

    enabled_for_deployment = optional(bool, false)

    enabled_for_template_deployment = optional(bool, false)

    tags = optional(map(string), {})
  }))
}
