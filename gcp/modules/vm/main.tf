# Module vm : image Ubuntu (source de données), IP publique statique et instance Compute Engine.
#
# À compléter : déplacer ici la source de données google_compute_image,
# l'adresse IP statique (pip) et l'instance (vm) de la séance 2,
# en gardant les mêmes noms de ressources (pip, vm) et les mêmes noms dans GCP.
# Le module reçoit le contenu de la clé publique (ssh_public_key), pas son chemin :
# il ne lit aucun fichier du poste qui l'appelle.
#
# Dans metadata :
#   ssh-keys = "${var.admin_username}:${trimspace(var.ssh_public_key)}"

data "google_compute_image" "ubuntu" {
  family  = "ubuntu-2404-lts-amd64"
  project = "ubuntu-os-cloud"
}

resource "google_compute_address" "pip" {
  name   = "pip-${var.prefix}"
  region = var.region
}

resource "google_compute_instance" "vm" {
  name         = "vam-${var.prefix}"
  machine_type = var.machine_type
  zone         = var.zone
  tags         = [var.ssh_tag]
  labels       = var.labels

  boot_disk {
    initialize_params {
      image = data.google_compute_image.ubuntu.self_link
    }
  }

  network_interface {
    subnetwork = var.subnet_id
    access_config {
      nat_ip = google_compute_address.pip.address
    }
  }

  metadata = {
    ssh-keys = "${var.admin_username}:${trimspace(var.ssh_public_key)}"
  }
}