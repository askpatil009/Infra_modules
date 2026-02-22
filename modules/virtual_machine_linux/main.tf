resource "azurerm_linux_virtual_machine" "vm" {
  for_each              = var.vms
  name                  = each.value.vmname
  location              = each.value.location
  resource_group_name   = each.value.resource_group_name
  network_interface_ids = [data.azurerm_network_interface.data-nic[each.key].id, ]

  size                            = each.value.size
  admin_username                  = each.value.username
  admin_password                  = each.value.password
  disable_password_authentication = each.value.password_aut

  os_disk {
    caching              = each.value.caching
    storage_account_type = each.value.sa_type
  }

  source_image_reference {
    publisher = each.value.publisher
    offer     = each.value.offer
    sku       = each.value.sku
    version   = each.value.version
  }
}

