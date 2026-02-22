module "resource_group" {
  source = "../../modules/resource_group"
  rgs    = var.rgs
}

module "virtual_network" {
  depends_on = [module.resource_group]
  source     = "../../modules/virtual_network"
  vnets      = var.vnets
}

module "public_ip" {
  depends_on = [module.resource_group]
  source     = "../../modules/public_ip"
  pips       = var.pips
}

module "subnet" {
  depends_on = [module.virtual_network]
  source     = "../../modules/subnet"
  snets      = var.snets
}

module "network_interface" {
  depends_on = [module.subnet, module.public_ip]
  source     = "../../modules/network_interface"
  nics       = var.nics
}

module "network_security_group" {
  depends_on = [module.subnet, module.network_interface]
  source     = "../../modules/network_security_group"
  nsgs       = var.nsgs
}

module "group_association" {
  depends_on = [module.subnet, module.network_interface, module.network_security_group]
  source     = "../../modules/group_association"
  nsgs       = var.nsgs
}

module "virtual_machine_linux" {
  depends_on = [module.network_interface, module.network_security_group]
  source     = "../../modules/virtual_machine_linux"
  vms        = var.vms
}









