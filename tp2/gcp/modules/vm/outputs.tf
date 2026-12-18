# À compléter : la sortie du module.
#
# - public_ip

output "public_ip" {
  value = google_compute_address.pip.address
}