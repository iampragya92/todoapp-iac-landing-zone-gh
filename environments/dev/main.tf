module "resource_group" {
  source               = "../../modules/azurerm_resource_group"
  resource_group_names = var.resource_group_names
}

output "rg_id" {
  value = module.resource_group.rg_id
}


module "virtual_network" {
  source     = "../../modules/azurerm_networks"
  depends_on = [module.resource_group]
  networks   = var.networks

}

module "public_ip_address" {
  depends_on          = [module.resource_group]
  source              = "../../modules/azurerm_public_ip"
  public_ip_addresses = var.public_ip_addresses

}


module "vm" {
  depends_on = [module.resource_group, module.virtual_network, module.public_ip_address]
  source     = "../../modules/azurerm_linux_virtual_machine"
  linux_vms  = var.linux_vms

}
