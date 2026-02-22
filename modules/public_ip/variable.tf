variable "pips" {
  type = map(object({
    pipname             = string
    location            = string
    resource_group_name = string
    allocation_method   = string
  }))
}
