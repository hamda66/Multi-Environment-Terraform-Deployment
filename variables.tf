variable "resource_group_name" {
  type = string
  default = "NULL"
  description = "resource group name"
}

variable "location" {
  type = string
  default = "West Europe"
  description = "Location of resource group"
}

variable "azurerm_virtual_network_name" {
  type = string
  default = "NULL"
}

variable "azurerm_subnet_name" {
  type = string
  default = "NULL"
}

variable "azurerm_network_security_group_name" {
  type = string
  default = "NULL_NSG"
}

variable "VNET_address_space" {
  type = set(string)
}

variable "Subnet_address_prefixes" {
  type = set(string)
}

