data "azurerm_network_interface" "NICid" {
  for_each = var.linuxvm
  name                = each.value.nic_name
  resource_group_name = each.value.resource_group_name
}

# Retrieve Key Vault information exiting in Azure
data "azurerm_key_vault" "KV" {
  for_each = var.linuxvm
  name                = each.value.key_vault_name
  resource_group_name = each.value.key_vault_resource_group
}

data "azurerm_key_vault_secret" "username" {
  for_each = var.linuxvm
  name         = each.value.admin_username
  key_vault_id = data.azurerm_key_vault.KV[each.key].id
}

data "azurerm_key_vault_secret" "password" {
  for_each = var.linuxvm
  name         = each.value.admin_password
  key_vault_id = data.azurerm_key_vault.KV[each.key].id
}