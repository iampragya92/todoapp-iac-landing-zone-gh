resource "azurerm_resource_group" "resource_group" {
  for_each = var.resource_group_names
  name     = each.value.rg_name
  location = each.value.location
  tags     = each.value.tags

}


output "rg_id" {
value = {for k, rg in azurerm_resource_group.resource_group: k=> rg.id}

}
