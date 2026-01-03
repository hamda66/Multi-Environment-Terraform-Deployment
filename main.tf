resource "azurerm_resource_group" "resource_group" {
  name     = var.resource_group_name
  location = var.location
}

resource "azurerm_virtual_network" "main_vnet" {
  name = var.azurerm_virtual_network_name
  resource_group_name = azurerm_resource_group.resource_group.name
  location = azurerm_resource_group.resource_group.location
    address_space = var.VNET_address_space
}

resource "azurerm_subnet" "Main_subnet" {
  name = var.azurerm_subnet_name
  virtual_network_name = azurerm_virtual_network.main_vnet.name
  resource_group_name = azurerm_resource_group.resource_group.name
  address_prefixes = var.Subnet_address_prefixes
}

resource "azurerm_network_security_group" "Main_NSG" {
  name = var.azurerm_network_security_group_name
  resource_group_name = azurerm_resource_group.resource_group.name
  location = azurerm_resource_group.resource_group.location
  security_rule {
    name                       = "standard_sec_rule"
    priority                   = 100
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = "*"
    source_address_prefix      = "*"
    destination_address_prefix = "*"
  }
}