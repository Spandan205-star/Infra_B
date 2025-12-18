
resource "azurerm_network_interface" "NIC" {
  for_each = var.nicvm
  name                = each.value.nic_name
  location            = each.value.location
  resource_group_name = each.value.resource_group_name

 dynamic "ip_configuration" {
  for_each = each.value.ip_configurations
  content {
    name                          = ip_configuration.value.name
    subnet_id                     = data.azurerm_subnet.subid001[each.key].id
    private_ip_address_allocation = ip_configuration.value.private_ip_address_allocation
    public_ip_address_id = data.azurerm_public_ip.pipid[each.key].id
  }
      
  }
}