# À compléter : les entrées du module.
#
# | Entrée         | Type   | Valeur par défaut |
# | -------------- | ------ | ----------------- |
# | prefix         | string |                   |
# | region         | string |                   |
# | zone           | string |                   |
# | subnet_id      | string |                   |
# | ssh_tag        | string |                   |
# | machine_type   | string | e2-micro          |
# | admin_username | string | azureuser         |
# | ssh_public_key | string |                   |

variable "prefix" {
  type = string
}

variable "region" {
  type = string
}

variable "zone" {
  type = string
}

variable "subnet_id" {
  type = string
}

variable "ssh_tag" {
  type = string
}

variable "machine_type" {
  type    = string
  default = "e2-micro"
}

variable "admin_username" {
  type    = string
  default = "azureuser"
}

variable "ssh_public_key" {
  type = string
}

variable "labels" {
  type    = map(string)
  default = {}
}