terraform {
  backend "azurerm" {
    resource_group_name  = "group10-infra-storage-rg"
    storage_account_name = "blacktechinfra10"
    container_name       = "group10container"
    key                  = "group10.tfstate"
    subscription_id      =  "f50e2678-92f1-4981-82d2-1c5f98d70297"
  }

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "=4.20.0"
    }
  }
}

# Configure the Microsoft Azure Provider
provider "azurerm" {
  # Configuration options
  features {}

  subscription_id = var.subscription_id
}