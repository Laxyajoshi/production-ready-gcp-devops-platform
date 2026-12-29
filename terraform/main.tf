
terraform {
  required_version = ">= 1.5.0"

  required_providers {
    google = {
      source  = "hashicorp/google"
      version = ">= 6.0, < 8.0"
    }
  }
}

provider "google" {
  project = var.project_id
  region  = var.region
}

# Create a custom VPC network
resource "google_compute_network" "main_vpc" {
  name                    = var.network_name
  auto_create_subnetworks = false
  description             = "Custom VPC for DevOps Platform"
}

# Create a subnet inside the VPC
resource "google_compute_subnetwork" "main_subnet" {
  name                     = var.subnet_name
  ip_cidr_range            = var.subnet_cidr
  region                   = var.region
  network                  = google_compute_network.main_vpc.id
  private_ip_google_access = true

  # Secondary IP range for Kubernetes Pods
  secondary_ip_range {
    range_name    = "gke-pods"
    ip_cidr_range = "10.20.0.0/16"
  }

  # Secondary IP range for Kubernetes Services
  secondary_ip_range {
    range_name    = "gke-services"
    ip_cidr_range = "10.30.0.0/20"
  }
}
