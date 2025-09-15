output "dev_center_id" {
  description = "The ID of the dev center."
  value       = azurerm_dev_center.dev_center.id
}

output "resource_group_name" {
  description = "The name of the resource group."
  value       = azurerm_resource_group.platform_rg.name
}
