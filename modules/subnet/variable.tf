variable "snets" {
  type = map(object({
    snetname            = string
    resource_group_name = string
    vnetname            = string
    address_prefixes    = list(string)
  }))
}
