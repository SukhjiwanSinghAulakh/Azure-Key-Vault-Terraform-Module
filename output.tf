
output "key_vault_ids" {
  description = "Key Vault resource IDs"

  value = {
    for key, kv in azurerm_key_vault.kv :
    key => kv.id
  }
}

output "key_vault_names" {
  description = "Key Vault names"

  value = {
    for key, kv in azurerm_key_vault.kv :
    key => kv.name
  }
}

output "key_vault_uris" {
  description = "Key Vault vault URIs"

  value = {
    for key, kv in azurerm_key_vault.kv :
    key => kv.vault_uri
  }
}
