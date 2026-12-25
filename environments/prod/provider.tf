terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 5.16.0"
    }
  }

  backend "azurerm" {
    resource_group_name  = "gajanan-rg-rajeev"
    storage_account_name = "stgrajeev09"
    container_name       = "nextops-prod"
    key = "nextops-prod.tfstate"
  }
}

provider "azurerm" {
  features {}
}
