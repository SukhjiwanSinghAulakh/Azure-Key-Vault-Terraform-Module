resource "azurerm_key_vault" "kv" {
  for_each = var.key_vaults

  name = "${lower(var.environment)}-kv-${each.value.name}"

  location = data.azurerm_resource_group.rg[each.key].location

  resource_group_name = data.azurerm_resource_group.rg[each.key].name

  tenant_id = each.value.tenant_id

  sku_name = each.value.sku_name

  # Enable Azure RBAC authorization
  rbac_authorization_enabled = each.value.rbac_authorization_enabled

  # Disable public network access
  public_network_access_enabled = each.value.public_network_access_enabled

  # Enable soft delete
  soft_delete_retention_days = each.value.soft_delete_retention_days

  # Enable purge protection
  purge_protection_enabled = each.value.purge_protection_enabled

  # Enable disk encryption support
  enabled_for_disk_encryption = each.value.enabled_for_disk_encryption

  # Enable deployment access
  enabled_for_deployment = each.value.enabled_for_deployment

  # Enable template deployment
  enabled_for_template_deployment = each.value.enabled_for_template_deployment

  tags = each.value.tags
}