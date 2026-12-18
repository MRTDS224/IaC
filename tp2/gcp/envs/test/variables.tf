variable "project_id" {
  description = "Identifiant du projet GCP (ex. mon-projet-iac-123456)"
  type        = string
}

variable "groupe" {
  description = "Identifiant du groupe, par exemple g1 (en minuscules)"
  type        = string
}

variable "region" {
  description = "Région GCP (europe-west9 = Paris)"
  type        = string
  default     = "europe-west9"
}

variable "zone" {
  description = "Zone GCP dans la région choisie"
  type        = string
  default     = "europe-west9-a"
}

variable "machine_type" {
  description = "Type de machine Compute Engine"
  type        = string
  default     = "e2-micro"

  validation {
    condition     = contains(["e2-micro", "e2-small"], var.machine_type)
    error_message = "Type non autorisé : e2-micro ou e2-small."
  }
}

variable "admin_username" {
  description = "Utilisateur administrateur de la VM"
  type        = string
  default     = "azureuser"
}

variable "allowed_ssh_ip" {
  description = "IP publique de la salle, seule autorisée en SSH"
  type        = string
}

locals {
  prefix = coalesce(var.prefix, "tp2-${var.groupe}")
}

variable "prefix" {
  description = "Préfixe des noms (par défaut tp2-<groupe>)"
  type        = string
  default     = null
}

variable "subnet_cidr" {
  description = "Plage CIDR du sous-réseau"
  type        = string
  default     = "10.0.1.0/24"
}