# 🚀 GCP Kubernetes Cluster – Terraform

This project provisions the core infrastructure on **Google Cloud Platform (GCP)** for a manually administered Kubernetes cluster. It is designed to provide a complete, modular environment — from networking and compute resources to load balancing and cluster bootstrap preparation.

---

## 📂 Project Structure

- **Root configuration**
  - `providers.tf` – Terraform and provider versions.
  - `variables.tf` – Root-level variables (project, region, zone, naming).
  - `main.tf` – Wires root variables into modules (currently the `network` module).
  - `outputs.tf` – Exposes key values from modules.
  - `terraform.tfvars.example` – Example variable values.

- **Modules**
  - `modules/network` – VPC, subnet, firewall rules, and static IP for the API LB.
  - `modules/compute` – Controller and worker instances.
  - `modules/loadbalancer` – External load balancer for the Kubernetes API server.
  - `modules/kubernetes` – (optional) cluster bootstrap resources.

---

## 🔑 Prerequisites

- Terraform >= **1.8.0** (latest stable recommended).
- Google provider >= **7.19.0**.
- A GCP project with billing enabled.
- Authentication configured:
  - `GOOGLE_APPLICATION_CREDENTIALS` set to a valid service account JSON key, **or**
  - `gcloud auth application-default login`.

---

## ⚙️ Quick Start

1. Copy and edit the example variables:

   ```bash
   cp terraform.tfvars.example terraform.tfvars
   ```

2. Initialize and validate the plan:

   ```bash
   terraform init
   terraform plan
   ```

3. Apply the infrastructure:

   ```bash
   terraform apply
   ```

After `apply`, the network resources (VPC, subnets, firewall rules, and static IP for the API endpoint) will be created. Compute instances and the rest of the Kubernetes setup can be added later using additional modules.

---

## 🌐 Network Architecture

This project provisions a custom **Virtual Private Cloud (VPC)** with multiple subnets across two GCP regions to support a highly available Kubernetes cluster. The design separates **controllers** and **workers** into distinct subnets, enabling role-based isolation and more secure firewall rules.

### 🔧 VPC and Subnets

| Region       | Subnet Name               | CIDR Range       | Role           |
|--------------|---------------------------|------------------|----------------|
| `us-central1`| `controllers-us-central1` | `10.240.0.0/24`  | Control Plane  |
| `us-central1`| `workers-us-central1`     | `10.241.0.0/24`  | Worker Nodes   |
| `us-west1`   | `controllers-us-west1`    | `10.242.0.0/24`  | Control Plane  |
| `us-west1`   | `workers-us-west1`        | `10.243.0.0/24`  | Worker Nodes   |

- **Controllers** host the Kubernetes API server, etcd, scheduler, and controller manager.  
- **Workers** run kubelet, container runtime, and host pods.  
- Subnets are regional, allowing you to spread nodes across zones for high availability.

### 🔐 Firewall Rules

- **Internal Traffic** (between controllers and workers):
  - TCP: `2379–2380` (etcd), `10250–10255` (kubelet APIs), `30000–32767` (NodePort services)
  - UDP: `53` (DNS)
  - ICMP: enabled for diagnostics

- **External Access** (restricted to trusted IPs via `trusted_ip` variable):
  - TCP `6443`: Kubernetes API server (controllers only)
  - TCP `22`: SSH access (controllers and workers)

### 📡 Static IP

A regional static IP is reserved for the Kubernetes API server. This IP will be fronted by a load balancer in later modules, ensuring a single stable endpoint for cluster administration.

---
