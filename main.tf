terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~>3.0"
    }
    random = {
      source = "hashicorp/random"
    }
  }
}

provider "azurerm" {
  features {}
}
# Generate a random string to make storage account name globally unique
resource "random_string" "suffix" {
  length  = 6
  special = false
  upper   = false
}

# Create a Resource Group
resource "azurerm_resource_group" "portfolio" {
  name     = "portfolio-rg"
  location = "uksouth"
}
resource "azurerm_storage_account" "portfolio" {
  name                     = "portfoliostorage${random_string.suffix.result}"
  resource_group_name      = azurerm_resource_group.portfolio.name
  location                 = azurerm_resource_group.portfolio.location
  account_tier             = "Standard"
  account_replication_type = "LRS"

  # Optional: Allow only HTTPS traffic is enforced by default in provider v4
  # network_rules can be used for fine-grained control
  network_rules {
    default_action             = "Deny"
    bypass                     = ["AzureServices"]
    ip_rules                   = []
    virtual_network_subnet_ids = []
  }

  tags = {
    environment = "Demo"
    project     = "Cloud Portfolio"
  }
}
