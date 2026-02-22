resource "azurerm_subnet_network_security_group_association" "nsgd_sga" {
  for_each                  = var.nsgs
  subnet_id                 = data.azurerm_subnet.data_subs[each.key].id
  network_security_group_id = data.azurerm_network_security_group.dnsg[each.key].id
}

