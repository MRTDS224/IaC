# À compléter : les entrées du module.
#
# | Entrée         | Type   | Valeur par défaut |
# | -------------- | ------ | ----------------- |
# | prefix         | string |                   |
# | region         | string |                   |
# | subnet_cidr    | string | 10.0.1.0/24       |
# | allowed_ssh_ip | string |                   |
#
# Les étiquettes communes (cours, tp, groupe) restent dans le bloc default_labels
# du provider : le module n'en a pas besoin.

variable "prefix" {
  type = string
}

variable "region" {
  type = string
}

variable "subnet_cidr" {
  type    = string
  default = "10.0.1.0/24"
}

variable "allowed_ssh_ip" {
  type = string
}