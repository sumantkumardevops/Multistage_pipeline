terraform {
  required_providers {
    azurerm = {
         source = "hashicorp/azurerm"
         version = "5.16.0"
    }
  }
   backend "azurerm" {
     resource_group_name = "kina-rg"
     storage_account_name = "kinasa123"
     container_name = "kina-sa-container"
     key = "dev-terraform.tfstate"
  }
}

provider "azurerm" {
   features {}
}