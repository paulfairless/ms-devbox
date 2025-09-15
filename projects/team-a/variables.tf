variable "subscription_id" {
  description = "The ID of the Azure subscription."
  type        = string
  default     = "YOUR_SUBSCRIPTION_ID"
}

variable "tenant_id" {
  description = "The ID of the Azure Active Directory tenant."
  type        = string
  default     = "YOUR_TENANT_ID"
}

variable "dev_center_id" {
  description = "The ID of the dev center."
  type        = string
}

variable "location" {
  description = "The Azure region where the resources will be created."
  type        = string
}

variable "resource_group_name" {
  description = "The name of the resource group."
  type        = string
}

variable "vnet_address_space" {
  description = "The address space for the virtual network."
  type        = list(string)
  default     = ["10.0.0.0/16"]
}

variable "subnet_address_space" {
  description = "The address space for the subnet."
  type        = list(string)
  default     = ["10.0.1.0/24"]
}
