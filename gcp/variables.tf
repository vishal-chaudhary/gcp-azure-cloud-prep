variable "project_id" {
  type        = string
  description = "Your GCP project ID"
}

variable "region" {
  type        = string
  description = "GCP region"
  default     = "us-central1"
}

variable "prefix" {
  type        = string
  description = "Name prefix for all resources"
  default     = "prep"
}

variable "trusted_ip_cidr" {
  type        = string
  description = "Your public IP in CIDR form, e.g. 203.0.113.5/32"
}
