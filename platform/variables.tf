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

variable "location" {
  description = "The Azure region where the resources will be created."
  type        = string
  default     = "East US"
}

variable "resource_group_name" {
  description = "The name of the resource group."
  type        = string
  default     = "rg-devplatform"
}

variable "dev_center_name" {
  description = "The name of the dev center."
  type        = string
  default     = "dc-devplatform"
}


variable "compute_gallery_name" {
  description = "The name of the Azure Compute Gallery."
  type        = string
  default     = "YOUR_COMPUTE_GALLERY_NAME"
}
