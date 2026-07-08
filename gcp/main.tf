terraform {
  required_version = ">= 1.5.0"
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 5.0"
    }
  }
}

provider "google" {
  project = var.project_id
  region  = var.region
}

# ---------------------------------------------------------------------------
# Networking: a VPC with one subnet
# Azure mirror: azurerm_virtual_network + azurerm_subnet
# ---------------------------------------------------------------------------
resource "google_compute_network" "vpc" {
  name                    = "${var.prefix}-vpc"
  auto_create_subnetworks = false
}

resource "google_compute_subnetwork" "subnet" {
  name          = "${var.prefix}-subnet"
  ip_cidr_range = "10.10.1.0/24"
  region        = var.region
  network       = google_compute_network.vpc.id
}

# ---------------------------------------------------------------------------
# Firewall: allow SSH only from your trusted IP
# Azure mirror: azurerm_network_security_group (see azure/main.tf)
# Note: GCP firewall lives on the network; Azure NSG attaches to a subnet/NIC.
# ---------------------------------------------------------------------------
resource "google_compute_firewall" "allow_ssh" {
  name    = "${var.prefix}-allow-ssh"
  network = google_compute_network.vpc.id

  allow {
    protocol = "tcp"
    ports    = ["22"]
  }
  source_ranges = [var.trusted_ip_cidr]
}

# ---------------------------------------------------------------------------
# Storage: one bucket
# Azure mirror: azurerm_storage_account
# Note: GCS names are globally unique; here we suffix with the project id.
# ---------------------------------------------------------------------------
resource "google_storage_bucket" "assets" {
  name                        = "${var.prefix}-assets-${var.project_id}"
  location                    = var.region
  uniform_bucket_level_access = true
  force_destroy               = true
}

output "vpc_name" {
  value = google_compute_network.vpc.name
}

output "bucket_name" {
  value = google_storage_bucket.assets.name
}
