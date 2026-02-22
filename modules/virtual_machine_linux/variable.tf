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
    nsg_name            = string
    nic_name            = string
  }))
}
