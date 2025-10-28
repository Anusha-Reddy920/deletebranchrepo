resource "azurerm_virtual_network" "Vnet" {
    name = "Vnet01"
    address_space = ["172.16.0.0/16"]
    resource_group_name = azurerm_resource_group.rg.name
    location = azurerm_resource_group.rg.location
  
}