variable "project_id" {
  description = "GCP project ID to deploy the cluster into."
  type        = string
}

variable "trusted_ip" {
  description = "Public IP address or CIDR block allowed to access SSH/API"
  type        = string
}

variable "region" {
  description = "GCP region for regional resources."
  type        = string
  default     = "us-central1"
}

variable "zone" {
  description = "GCP zone for zonal resources (controllers/workers)."
  type        = string
  default     = "us-central1-a"
}

variable "network_name" {
  description = "Name of the VPC network for the Kubernetes cluster."
  type        = string
  default     = "k8s-cluster-network"
}

variable "subnet_name" {
  description = "Name of the subnet for the Kubernetes cluster nodes."
  type        = string
  default     = "k8s-cluster-subnet"
}

variable "network_cidr" {
  description = "CIDR range for the Kubernetes cluster subnet."
  type        = string
  default     = "10.240.0.0/24"
}

variable "internal_source_ranges" {
  description = "CIDR ranges that are allowed full internal access in the cluster network."
  type        = list(string)
  default     = [
    "10.240.0.0/24",
    "10.200.0.0/16",
  ]
}

variable "external_source_ranges" {
  description = "CIDR ranges that can access the public-facing Kubernetes API (and SSH)."
  type        = list(string)
  default     = ["0.0.0.0/0"]
}

variable "external_allowed_tcp_ports" {
  description = "TCP ports allowed from external networks (e.g. SSH and Kubernetes API)."
  type        = list(string)
  default     = ["22", "6443"]
}

variable "api_address_name" {
  description = "Name of the static IP address for the Kubernetes API load balancer."
  type        = string
  default     = "k8s-api-address"
}

