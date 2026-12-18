# Le nom du bucket est celui affiché par scripts/creer-stockage-etat.sh.
# Le bloc backend n'accepte pas de variables : la valeur est écrite en dur.
# Le backend gcs gère nativement le verrouillage d'état (objet default.tflock).
terraform {
  backend "gcs" {
    bucket = "tfstate-g100-project-fa4171ac-30e3-43a2-b40" # à remplacer
    prefix = "test"
  }
}
