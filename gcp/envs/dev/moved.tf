# Les ressources créées en séance 2 changent d'adresse en entrant dans les modules.
# Ces blocs indiquent à Terraform qu'il s'agit des mêmes objets : rien n'est recréé.

moved {
  from = google_compute_network.vpc
  to   = module.network.google_compute_network.vpc
}

moved {
  from = google_compute_subnetwork.subnet
  to   = module.network.google_compute_subnetwork.subnet
}

moved {
  from = google_compute_firewall.ssh
  to   = module.network.google_compute_firewall.ssh
}

moved {
  from = google_compute_address.pip
  to   = module.vm.google_compute_address.pip
}

moved {
  from = google_compute_instance.vm
  to   = module.vm.google_compute_instance.vm
}