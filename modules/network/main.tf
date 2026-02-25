resource "google_compute_network" "k8s_network" {
  name                    = var.network_name
  project                 = var.project_id
  auto_create_subnetworks = false
}

# Subnet for controllers in us-central1
resource "google_compute_subnetwork" "controllers_central" {
  name          = "controllers-us-central1"
  project       = var.project_id
  region        = "us-central1"
  network       = google_compute_network.k8s_network.id
  ip_cidr_range = "10.240.0.0/24"
}

# Subnet for workers in us-central1
resource "google_compute_subnetwork" "workers_central" {
  name          = "workers-us-central1"
  project       = var.project_id
  region        = "us-central1"
  network       = google_compute_network.k8s_network.id
  ip_cidr_range = "10.241.0.0/24"
}

# Subnet for controllers in us-west1
resource "google_compute_subnetwork" "controllers_west" {
  name          = "controllers-us-west1"
  project       = var.project_id
  region        = "us-west1"
  network       = google_compute_network.k8s_network.id
  ip_cidr_range = "10.242.0.0/24"
}

# Subnet for workers in us-west1
resource "google_compute_subnetwork" "workers_west" {
  name          = "workers-us-west1"
  project       = var.project_id
  region        = "us-west1"
  network       = google_compute_network.k8s_network.id
  ip_cidr_range = "10.243.0.0/24"
}


resource "google_compute_firewall" "internal" {
  name    = "k8s-allow-internal"
  project = var.project_id
  network = google_compute_network.k8s_network.name

  allow {
    protocol = "tcp"
    ports    = ["2379-2380", "10250", "10255", "30000-32767"]
  }

  allow {
    protocol = "udp"
    ports    = ["53"] # DNS between pods/nodes
  }

  allow {
    protocol = "icmp"
  }

  source_tags = ["controller", "worker"]
  target_tags = ["controller", "worker"]
}


resource "google_compute_firewall" "external_api" {
  name    = "k8s-allow-api-external"
  project = var.project_id
  network = google_compute_network.k8s_network.name

  allow {
    protocol = "tcp"
    ports    = ["6443"] # Kubernetes API server
  }

  source_ranges = [var.trusted_ip] # restrict to trusted IPs
  target_tags   = ["controller"]
}

resource "google_compute_firewall" "external_ssh" {
  name    = "k8s-allow-ssh-external"
  project = var.project_id
  network = google_compute_network.k8s_network.name

  allow {
    protocol = "tcp"
    ports    = ["22"]
  }

  source_ranges = [var.trusted_ip] # restrict to trusted IPs
  target_tags   = ["controller", "worker"]
}


resource "google_compute_address" "k8s_api" {
  name    = var.api_address_name
  project = var.project_id
  region  = var.region
}

