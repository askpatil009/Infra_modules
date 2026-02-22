resource "azurerm_subnet" "snet" {
    for_each = var.snets
  name                 = each.value.snetname
  resource_group_name  = each.value.resource_group_name
  virtual_network_name = each.value.vnetname
  address_prefixes     = each.value.address_prefixes
}