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

locals {
  config = yamldecode(file("${path.module}/project.yaml"))
}

resource "azurerm_virtual_network" "vnet" {
  name                = local.config.network.vnet_name
  address_space       = local.config.network.vnet_address_space
  location            = var.location
  resource_group_name = var.resource_group_name
}

resource "azurerm_subnet" "subnet" {
  name                 = local.config.network.subnet_name
  resource_group_name  = var.resource_group_name
  virtual_network_name = azurerm_virtual_network.vnet.name
  address_prefixes     = local.config.network.subnet_address_space
}

resource "azurerm_dev_center_network_connection" "network_connection" {
  name                = local.config.network.network_connection_name
  dev_center_id       = var.dev_center_id
  subnet_id           = azurerm_subnet.subnet.id
  domain_join_type    = "AzureAD"
  location            = var.location
}

resource "azurerm_dev_center_project" "project" {
  name                = local.config.project_name
  dev_center_id       = var.dev_center_id
  location            = var.location
  resource_group_name = var.resource_group_name
}

resource "azurerm_dev_center_pool" "pool" {
  for_each = { for pool in local.config.pools : pool.name => pool }

  name                     = each.value.name
  project_id               = azurerm_dev_center_project.project.id
  network_connection_name  = azurerm_dev_center_network_connection.network_connection.name
  devbox_definition_name   = each.value.devbox_definition_name
  location                 = var.location
  local_administrator_enabled = each.value.local_administrator_enabled
}