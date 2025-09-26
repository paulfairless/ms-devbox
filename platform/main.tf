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

resource "azurerm_resource_group" "platform_rg" {
  name     = var.resource_group_name
  location = var.location
}

resource "azurerm_dev_center" "dev_center" {
  name                = var.dev_center_name
  resource_group_name = azurerm_resource_group.platform_rg.name
  location            = azurerm_resource_group.platform_rg.location

  tags = {
    "cost-center" = "platform"
  }
}


resource "azurerm_dev_center_dev_box_definition" "dev_box_definition" {
  name                = "dev-box-def"
  dev_center_id       = azurerm_dev_center.dev_center.id
  location            = azurerm_resource_group.platform_rg.location
  image_reference_id  = "/subscriptions/${var.subscription_id}/resourceGroups/${var.resource_group_name}/providers/Microsoft.Compute/galleries/${var.compute_gallery_name}/images/ubuntu-2004"
  sku_name            = "general_i_8c32gb256ssd_v2"
  os_storage_type     = "Ssd_256gb"
}

resource "azurerm_dev_center_dev_box_definition" "dev_box_definition_large" {
  name                = "dev-box-def-large"
  dev_center_id       = azurerm_dev_center.dev_center.id
  location            = azurerm_resource_group.platform_rg.location
  image_reference_id  = "/subscriptions/${var.subscription_id}/resourceGroups/${var.resource_group_name}/providers/Microsoft.Compute/galleries/${var.compute_gallery_name}/images/ubuntu-2004"
  sku_name            = "general_i_16c64gb512ssd_v2"
  os_storage_type     = "Ssd_512gb"
}
