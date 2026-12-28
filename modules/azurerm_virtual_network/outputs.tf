output "vnet_id" {
  description = "ID of the virtual network."
  value       = azurerm_virtual_network.vnet.id
}

output "vnet_guid" {
  description = "GUID of the virtual network."
  value       = azurerm_virtual_network.vnet.guid
}

output "vnet_name" {
  description = "Name of the virtual network."
  value       = azurerm_virtual_network.vnet.name
}

output "subnet_ids" {
  description = "Map of subnet keys to subnet resource IDs."
  value       = { for k, snet in azurerm_subnet.subnet : k => snet.id }
}
