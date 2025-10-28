resource "azurerm_virtual_network" "Vnet" {
    name = "Vnet01"
    address_space = ["172.16.0.0/16"]
    resource_group_name = azurerm_resource_group.rg.name
    location = azurerm_resource_group.rg.location
  
}

resource "azurerm_subnet" "subnet" {
    address_prefixes = ["172.16.1.0/24"]
    name = "Subnet01"
    resource_group_name = azurerm_resource_group.rg.name
    virtual_network_name = azurerm_virtual_network.Vnet.name
  
}