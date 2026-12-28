output "resource_group_ids" {
  description = "Map of resource group keys to resource IDs."
  value       = { for k, rg in azurerm_resource_group.rg : k => rg.id }
}

output "virtual_networks" {
  description = "Map of virtual network outputs keyed by VNet key."
  value = {
    for k, vnet in module.azurerm_virtual_network : k => {
      id         = vnet.vnet_id
      guid       = vnet.vnet_guid
      name       = vnet.vnet_name
      subnet_ids = vnet.subnet_ids
    }
  }
}
