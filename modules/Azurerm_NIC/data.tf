data "azurerm_subnet" "subid001" {
  for_each = var.nicvm
  name                 = each.value.subnet_name
  virtual_network_name = each.value.vnet_name
  resource_group_name  = each.value.resource_group_name
}
data "azurerm_public_ip" "pipid" {
  for_each = var.nicvm
  name                = each.value.public_ip_name
  resource_group_name = each.value.resource_group_name
}