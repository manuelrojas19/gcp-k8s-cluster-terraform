variable "project_id" {
  description = "GCP project ID."
  type        = string
}

variable "region" {
  description = "Region for regional resources."
  type        = string
}

variable "network_name" {
  description = "Name of the VPC network."
  type        = string
}

variable "subnet_name" {
  description = "Name of the subnet."
  type        = string
}

variable "network_cidr" {
  description = "CIDR range for the subnet."
  type        = string
}

variable "internal_source_ranges" {
  description = "CIDR ranges allowed full internal access."
  type        = list(string)
}

variable "external_source_ranges" {
  description = "CIDR ranges allowed to access from the outside."
  type        = list(string)
}

variable "external_allowed_tcp" {
  description = "TCP ports allowed from external ranges."
  type        = list(string)
}

variable "api_address_name" {
  description = "Name of the static IP address for the Kubernetes API LB."
  type        = string
}

variable "trusted_ip" {
  description = "Public IP address or CIDR block allowed to access SSH/API"
  type        = string
}


