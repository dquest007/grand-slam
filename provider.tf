terraform {
  backend "azurerm" {
    # resource_group_name  = "group10-infra-storage-rg"
    # storage_account_name = "blacktechinfra10"
    # container_name       = "group10container"
    # key                  = "jc4eNij1eIXB7Q0W2Ox1j6kFPvD6UwqkPQ5GTU7nfS2L9flIOZkuK8t0cYe1tFEUmNEEVZ58LtDK+AStn9iixQ=="
    # subscription_id      =  "f50e2678-92f1-4981-82d2-1c5f98d70297"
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