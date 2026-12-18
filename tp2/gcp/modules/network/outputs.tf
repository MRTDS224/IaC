# À compléter : les sorties du module, utilisées par l'environnement
# pour appeler le module vm.
#
# - subnet_id
# - ssh_tag   (l'étiquette réseau utilisée par target_tags, ex. "ssh-${var.prefix}")

output "subnet_id" {
  value = google_compute_subnetwork.subnet.id
}

output "ssh_tag" {
  value = "ssh-${var.prefix}"
}