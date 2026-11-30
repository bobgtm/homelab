terraform {
  required_version = ">=1.5"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.0"
    }

    azuread = {
      source  = "hashicorp/azuread"
      version = "~> 3.0"
    }

    random = {
      source  = "hashicorp/random"
      version = "~> 3.6"
    }
  }

  backend "azurerm" {
    resource_group_name  = "rg-barrelbook-tfstate"
    storage_account_name = "stbarrelbooktfbvvxop"
    container_name       = "tfstate"
    key                  = "barrelbook.tfstate"
    use_azuread_auth     = true
  }
}

provider "azurerm" {
  features {}
}
