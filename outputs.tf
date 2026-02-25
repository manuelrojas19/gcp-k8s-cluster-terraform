output "network_name" {
  description = "Name of the Kubernetes VPC network."
  value       = module.network.network_name
}

output "subnet_self_link" {
  description = "Self link of the Kubernetes subnet."
  value       = module.network.subnet_self_link
}

output "api_address" {
  description = "Static external IP address reserved for the Kubernetes API load balancer."
  value       = module.network.api_address
}

