resource_group_name = "dev-resource-group"
location = "uksouth"

azurerm_virtual_network_name = "dev-vnet"
VNET_address_space = [ "10.10.0.0/16" ]

azurerm_subnet_name = "dev-subnet"
Subnet_address_prefixes = [ "10.10.1.0/24" ]

azurerm_network_security_group_name = "dev-NSG"