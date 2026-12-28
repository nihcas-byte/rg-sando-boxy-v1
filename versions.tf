terraform {
  required_version = ">= 1.5.0"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "5.11.0"
    }
  }
  
  backend "azurerm" {
  resource_group_name  = "rg-tf-backend"
  storage_account_name = "mytfbackend01"
  container_name       = "test-tfstate"
  key                  = "test.vnet-lb-test-latest.terraform.tfstate"
  }
}
