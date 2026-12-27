
output "vpc_name" {
  description = "Name of the created VPC"
  value       = google_compute_network.main_vpc.name
}

output "subnet_name" {
  description = "Name of the created subnet"
  value       = google_compute_subnetwork.main_subnet.name
}

output "subnet_self_link" {
  description = "Full resource link of the created subnet"
  value       = google_compute_subnetwork.main_subnet.self_link
}
