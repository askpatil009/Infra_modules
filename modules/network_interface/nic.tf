resource "azurerm_network_interface" "nic" {
  for_each            = var.nics
  name                = each.value.nicname
  location            = each.value.location
  resource_group_name = each.value.resource_group_name

  ip_configuration {
    name                          = each.value.ip_configuration_name
    subnet_id                     = data.azurerm_subnet.data_snet[each.key].id
    public_ip_address_id          = data.azurerm_public_ip.data_pip[each.key].id
    private_ip_address_allocation = each.value.private_ip_address_allocation
  }
}



