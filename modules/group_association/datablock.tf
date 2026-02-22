
data "azurerm_subnet" "data_subs" {
  for_each             = var.nsgs
  name                 = each.value.snetname
  resource_group_name  = each.value.resource_group_name
  virtual_network_name = each.value.vnetname
}

data "azurerm_network_security_group" "dnsg" {
  for_each            = var.nsgs
  name                = each.value.nsg_name
  resource_group_name = each.value.resource_group_name
}