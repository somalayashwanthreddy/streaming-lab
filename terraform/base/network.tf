resource "google_compute_network" "vpc" {
  name                    = "streaming-vpc"
  auto_create_subnetworks = false
}

resource "google_compute_subnetwork" "main" {
  name                     = "streaming-subnet"
  region                   = var.region
  network                  = google_compute_network.vpc.id
  ip_cidr_range            = "10.10.0.0/24"
  private_ip_google_access = true # reach Google APIs without public IPs
}

# Machines in the subnet can talk to each other (Dataproc needs this)
resource "google_compute_firewall" "internal" {
  name          = "allow-internal"
  network       = google_compute_network.vpc.id
  source_ranges = ["10.10.0.0/24"]
  allow { protocol = "tcp" }
  allow { protocol = "udp" }
  allow { protocol = "icmp" }
}

# SSH into the VM through Google's IAP proxy only, for Day 3
resource "google_compute_firewall" "iap_ssh" {
  name          = "allow-iap-ssh"
  network       = google_compute_network.vpc.id
  source_ranges = ["35.235.240.0/20"]
  allow {
    protocol = "tcp"
    ports    = ["22"]
  }
}
