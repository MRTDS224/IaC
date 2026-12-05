terraform {
  required_version = ">= 1.6"

  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 6.0"
    }
  }
}

# Les identifiants viennent d'Application Default Credentials
# (après gcloud auth application-default login) :
# rien de secret n'est écrit dans le code.
provider "google" {
  project = var.project_id
  region  = var.region
  zone    = var.zone

  # Étiquettes (labels) ajoutées à toutes les ressources qui en acceptent.
  default_labels = {
    cours  = "iac"
    tp     = "tp2"
    groupe = var.groupe
  }
}
