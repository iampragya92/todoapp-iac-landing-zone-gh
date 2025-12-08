resource "azurerm_virtual_network" "vnet" {
  for_each            = var.networks
  name                = each.value.vnet_name
  resource_group_name = each.value.rg_name
  location            = each.value.location
  address_space       = each.value.vnet_cidr
  dynamic "subnet" {
    for_each = each.value.subnets
    content {
      name             = subnet.value.subnet_name
      address_prefixes = subnet.value.subnet_cidr
    }

  }


}
