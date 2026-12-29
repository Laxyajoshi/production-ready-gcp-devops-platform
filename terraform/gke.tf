
resource "google_container_cluster" "primary" {
  name     = "devops-platform-gke"
  location = var.region

  # Enable GKE Autopilot
  enable_autopilot = true

  # Connect to our existing custom VPC and subnet
  network    = google_compute_network.main_vpc.id
  subnetwork = google_compute_subnetwork.main_subnet.id

  # Use the secondary IP ranges created earlier
  networking_mode = "VPC_NATIVE"

  ip_allocation_policy {
    cluster_secondary_range_name  = "gke-pods"
    services_secondary_range_name = "gke-services"
  }

  # Enable Workload Identity
  workload_identity_config {
    workload_pool = "${var.project_id}.svc.id.goog"
  }

  # Regular release channel
  release_channel {
    channel = "REGULAR"
  }

  # Allow Terraform-managed deletion during project cleanup
  deletion_protection = false
}
