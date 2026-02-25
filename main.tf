module "network" {
  source = "./modules/network"

  project_id              = var.project_id
  trusted_ip              = var.trusted_ip
  region                  = var.region
  network_name            = var.network_name
  subnet_name             = var.subnet_name
  network_cidr            = var.network_cidr
  internal_source_ranges  = var.internal_source_ranges
  external_source_ranges  = var.external_source_ranges
  external_allowed_tcp    = var.external_allowed_tcp_ports
  api_address_name        = var.api_address_name
}

