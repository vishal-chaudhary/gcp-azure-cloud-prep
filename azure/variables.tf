variable "subscription_id" {
  type        = string
  description = "Your personal Azure learning subscription ID"
}

variable "location" {
  type        = string
  description = "Azure region"
  default     = "eastus"
}

variable "prefix" {
  type        = string
  description = "Name prefix for all resources"
  default     = "prep"
}

variable "suffix" {
  type        = string
  description = "Short unique suffix for the globally-unique storage account name (lowercase/numbers only), e.g. 'js01'"
}

variable "trusted_ip_cidr" {
  type        = string
  description = "Your public IP in CIDR form, e.g. 203.0.113.5/32"
}
