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
