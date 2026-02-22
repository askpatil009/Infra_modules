variable "vnets" {
  type = map(object({
    vnetname            = string
    location            = string
    resource_group_name = string
    address_space       = list(string)
  }))
}
