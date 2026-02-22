 variable "rgs" {
  type = map(object({
    rgname   = string
    location = string
  }))
}


variable "vnets" {
  type = map(object({
    vnetname            = string
    location            = string
    resource_group_name = string
    address_space       = list(string)
  }))
}

variable "pips" {
  type = map(object({
    pipname             = string
    location            = string
    resource_group_name = string
    allocation_method   = string
  }))
}


variable "snets" {
  type = map(object({
    snetname            = string
    resource_group_name = string
    vnetname            = string
    address_prefixes    = list(string)
  }))
}

variable "nics" {
  type = map(object({
    nicname                       = string
    location                      = string
    resource_group_name           = string
    snetname                      = string
    vnetname                      = string
    pipname                       = string
    ip_configuration_name         = string
    private_ip_address_allocation = string
  }))
}

variable "nsgs" {
  type = map(object({
    nsg_name            = string
    location            = string
    resource_group_name = string
    snetname            = string
    vnetname            = string
  }))
}

variable "vms" {
  type = map(object({
    vmname              = string
    location            = string
    resource_group_name = string
    size                = string
    username            = string
    password            = string
    password_aut        = bool
    caching             = string
    sa_type             = string
    publisher           = string
    offer               = string
    sku                 = string
    version             = string
    nsg_name = string
    nic_name = string
  }))
}
