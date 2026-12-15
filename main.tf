
# Enable Compute Engine API

resource "google_project_service" "compute" {
  project            = var.project_id
  service            = "compute.googleapis.com"
  disable_on_destroy = false
}

# VPC 1

resource "google_compute_network" "vpc_1" {
  name                    = "vpc-1"
  auto_create_subnetworks = false

  depends_on = [google_project_service.compute]
}

# VPC 2

resource "google_compute_network" "vpc_2" {
  name                    = "vpc-2"
  auto_create_subnetworks = false

  depends_on = [google_project_service.compute]
}

# Subnet 1

resource "google_compute_subnetwork" "subnet_1" {
  name          = "subnet-1"
  network       = google_compute_network.vpc_1.id
  ip_cidr_range = "10.0.1.0/24"
  region        = var.region
}

# Subnet 2

resource "google_compute_subnetwork" "subnet_2" {
  name          = "subnet-2"
  network       = google_compute_network.vpc_2.id
  ip_cidr_range = "10.0.2.0/24"
  region        = var.region
}

# Firewall for VPC 1

resource "google_compute_firewall" "firewall_vpc_1" {
  name      = "allow-ssh-icmp-vpc-1"
  network   = google_compute_network.vpc_1.name
  direction = "INGRESS"

  target_tags = ["allow-ssh-icmp-vpc-1"]

  allow {
    protocol = "tcp"
    ports    = ["22"]
  }

  allow {
    protocol = "icmp"
  }

  source_ranges = var.ssh_source_ranges
}

# Firewall for VPC 2

resource "google_compute_firewall" "firewall_vpc_2" {
  name      = "allow-ssh-icmp-vpc-2"
  network   = google_compute_network.vpc_2.name
  direction = "INGRESS"

  target_tags = ["allow-ssh-icmp-vpc-2"]

  allow {
    protocol = "tcp"
    ports    = ["22"]
  }

  allow {
    protocol = "icmp"
  }

  source_ranges = var.ssh_source_ranges
}

# Compute Engine VM

resource "google_compute_instance" "vm_terraform" {
  name         = var.vm_name
  machine_type = var.machine_type
  zone         = var.zone

  tags = [
    "allow-ssh-icmp-vpc-1",
    "allow-ssh-icmp-vpc-2"
  ]

  boot_disk {
    initialize_params {
      image = "ubuntu-os-cloud/ubuntu-2404-lts-amd64"
      size  = 10
      type  = "pd-balanced"

      labels = {
        my_label = "value"
      }
    }
  }

  # First network interface - VPC 1

  network_interface {
    network    = google_compute_network.vpc_1.id
    subnetwork = google_compute_subnetwork.subnet_1.id

    access_config {}
  }

  # Second network interface - VPC 2

  network_interface {
    network    = google_compute_network.vpc_2.id
    subnetwork = google_compute_subnetwork.subnet_2.id
  }

  metadata = {
    foo = "bar"
  }

  metadata_startup_script = <<-EOF
    #!/bin/bash
    echo "Terraform GCP VM is running" > /test.txt
  EOF

  depends_on = [
    google_project_service.compute,
    google_compute_firewall.firewall_vpc_1,
    google_compute_firewall.firewall_vpc_2
  ]
}
