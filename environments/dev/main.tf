module "resource_group" {
  source = "../../modules/azurerm_resource_group"
  resource_group_names = var.resource_group_names
}

output "rg_id" {
  value = module.resource_group.rg_id
}
