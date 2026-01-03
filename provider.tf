terraform {
  required_providers {
    azurerm = {
      source = "hashicorp/azurerm"
      version = "~> 4.5.0"
    }
  }
  backend "azurerm" {
    storage_account_name = "storage"
    resource_group_name = "demo"
    container_name = "tfstate"
    key = "terraform.tfstate"
  }
}

provider "azurerm" {
  # Configuration options
  features {
    
  }
  subscription_id = ""
}