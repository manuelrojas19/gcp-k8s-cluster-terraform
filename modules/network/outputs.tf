output "network_name" {
  description = "Name of the Kubernetes VPC network."
  value       = google_compute_network.k8s_network.name
}

output "subnet_self_link" {
  description = "Self link of the Kubernetes subnet."
  value       = google_compute_subnetwork.k8s_subnet.self_link
}

output "api_address" {
  description = "Static external IP address reserved for the Kubernetes API."
  value       = google_compute_address.k8s_api.address
}

