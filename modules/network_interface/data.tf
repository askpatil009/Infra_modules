data "azurerm_subnet" "data_snet" {
  for_each             = var.nics
  name                 = each.value.snetname
  resource_group_name  = each.value.resource_group_name
  virtual_network_name = each.value.vnetname
}

data "azurerm_public_ip" "data_pip" {
  for_each            = var.nics
  name                = each.value.pipname
  resource_group_name = each.value.resource_group_name
}


