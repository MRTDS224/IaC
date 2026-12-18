# Module network : VPC personnalisé, sous-réseau et règle de pare-feu SSH.
#
# À compléter : déplacer ici les trois ressources réseau de la séance 2,
# en gardant les mêmes noms de ressources (vpc, subnet, ssh)
# et les mêmes noms dans GCP (vpc-${var.prefix}, snet-${var.prefix}, fw-ssh-${var.prefix}).
# Les valeurs écrites en dur deviennent des variables du module :
# préfixe des noms, région, plage d'adresses du sous-réseau, IP autorisée en SSH
# (avec le local ssh_cidr pour ajouter /32 si nécessaire).

locals {
  ssh_cidr = strcontains(var.allowed_ssh_ip, "/") ? var.allowed_ssh_ip : "${var.allowed_ssh_ip}/32"
}

resource "google_compute_network" "vpc" {
  name                    = "vpc-${var.prefix}"
  auto_create_subnetworks = false
}

resource "google_compute_subnetwork" "subnet" {
  name          = "snet-${var.prefix}"
  ip_cidr_range = var.subnet_cidr
  region        = var.region
  network       = google_compute_network.vpc.id
}

resource "google_compute_firewall" "ssh" {
  name      = "fw-ssh-${var.prefix}"
  network   = google_compute_network.vpc.id
  direction = "INGRESS"
  priority  = 100

  allow {
    protocol = "tcp"
    ports    = ["22"]
  }

  source_ranges = [local.ssh_cidr]
  target_tags   = ["ssh-${var.prefix}"]
}