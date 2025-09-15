terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 3.0"
    }
  }
}

provider "azurerm" {
  features {}
  subscription_id = var.subscription_id
  tenant_id       = var.tenant_id
}

resource "azurerm_virtual_network" "vnet" {
  name                = "vnet-team-a"
  address_space       = var.vnet_address_space
  location            = var.location
  resource_group_name = var.resource_group_name
}

resource "azurerm_subnet" "subnet" {
  name                 = "snet-team-a"
  resource_group_name  = var.resource_group_name
  virtual_network_name = azurerm_virtual_network.vnet.name
  address_prefixes     = var.subnet_address_space
}

resource "azurerm_dev_center_network_connection" "network_connection" {
  name                = "nc-team-a"
  dev_center_id       = var.dev_center_id
  subnet_id           = azurerm_subnet.subnet.id
  domain_join_type    = "AzureAD"
  location            = var.location
}

resource "azurerm_dev_center_project" "project" {
  name                = "project-team-a"
  dev_center_id       = var.dev_center_id
  location            = var.location
  resource_group_name = var.resource_group_name
}

resource "azurerm_dev_center_pool" "pool" {
  name                     = "pool-team-a"
  project_id               = azurerm_dev_center_project.project.id
  network_connection_name  = azurerm_dev_center_network_connection.network_connection.name
  devbox_definition_name   = "dev-box-def"
  location                 = var.location
  local_administrator_enabled = true
}
