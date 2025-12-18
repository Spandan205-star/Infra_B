terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = ">= 4.0.0"
    }
    
  }
}

provider "azurerm" {
  features {}

  subscription_id = "c82f73c5-c6f7-4eae-b81d-1253487ac324"
  
}