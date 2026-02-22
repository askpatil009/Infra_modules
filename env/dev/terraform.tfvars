rgs = {
  rgs1 = {
    rgname   = "demorg"
    location = "japanwest"
  }
}

vnets = {
  vnet1 = {
    vnetname            = "demovnet"
    location            = "japanwest"
    resource_group_name = "demorg"
    address_space       = ["10.0.0.0/16"]
  }
}

pips = {
  fe_pip = {
    pipname             = "fe_public_ip"
    location            = "japanwest"
    resource_group_name = "demorg"
    allocation_method   = "Static"
  }

  be_pip = {
    pipname             = "be_public_ip"
    location            = "japanwest"
    resource_group_name = "demorg"
    allocation_method   = "Static"
  }
}

snets = {
  fe_snet = {
    snetname            = "fe_subnet"
    resource_group_name = "demorg"
    vnetname            = "demovnet"
    address_prefixes    = ["10.0.1.0/24"]
  }

  be_snet = {
    snetname            = "be_subnet"
    resource_group_name = "demorg"
    vnetname            = "demovnet"
    address_prefixes    = ["10.0.2.0/24"]
  }
}

nics = {

  fe_nic = {
    nicname             = "fe_network_interface"
    location            = "japanwest"
    resource_group_name = "demorg"
    snetname            = "fe_subnet"
    vnetname            = "demovnet"
    pipname             = "fe_public_ip"

    ip_configuration_name         = "internal"
    private_ip_address_allocation = "Dynamic"
  }

  be_nic = {
    nicname             = "be_network_interface"
    location            = "japanwest"
    resource_group_name = "demorg"
    snetname            = "be_subnet"
    vnetname            = "demovnet"
    pipname             = "be_public_ip"

    ip_configuration_name         = "internal"
    private_ip_address_allocation = "Dynamic"
  }
}

nsgs = {
  fe-nsg = {
    nsg_name            = "fe-network_security"
    location            = "japanwest"
    resource_group_name = "demorg"
    snetname            = "fe_subnet"
    vnetname            = "demovnet"
  }

  be-nsg = {
    nsg_name            = "be-network_security"
    location            = "japanwest"
    resource_group_name = "demorg"
    snetname            = "be_subnet"
    vnetname            = "demovnet"
  }
}


vms = {
  fe-vms = {
    vmname              = "fe-vm"
    size                = "Standard_D2s_v5"
    username            = "patilabhi"
    password            = "Abhishek@2026"
    password_aut        = false
    caching             = "ReadWrite"
    sa_type             = "Standard_LRS"
    publisher           = "Canonical"
    offer               = "0001-com-ubuntu-server-jammy"
    sku                 = "22_04-lts"
    version             = "latest"
    nsg_name            = "fe-nsg"
    resource_group_name = "demorg"
    location            = "japanwest"
    nic_name            = "fe_network_interface"
  }

  be-vms = {
    vmname              = "be-vm"
    size                = "Standard_D2s_v5"
    username            = "patilabhi"
    password            = "Abhishek@2026"
    password_aut        = false
    caching             = "ReadWrite"
    sa_type             = "Standard_LRS"
    publisher           = "Canonical"
    offer               = "0001-com-ubuntu-server-jammy"
    sku                 = "22_04-lts"
    version             = "latest"
    nsg_name            = "be-nsg"
    resource_group_name = "demorg"
    location            = "japanwest"
    nic_name            = "be_network_interface"
  }
}
