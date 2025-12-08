resource "azurerm_public_ip" "frontend_vm_pip" {
for_each = var.public_ip_addresses
name = each.value.pip_name
resource_group_name = each.value.rg_name
location = each.value.location
allocation_method = each.value.allocation_method

}
