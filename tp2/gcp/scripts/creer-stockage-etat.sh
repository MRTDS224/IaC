#!/bin/bash
# Étape 1 : crée le stockage de l'état Terraform du groupe, sur GCP.
# Usage : bash scripts/creer-stockage-etat.sh g1 [europe-west9]
# À lancer une seule fois par groupe : ce bucket Cloud Storage est géré hors
# de Terraform et survit à terraform destroy.
set -euo pipefail

GROUPE="${1:?Usage : $0 <groupe> [region]}"
REGION="${2:-europe-west9}"

# Le nom d'un bucket Cloud Storage est unique dans tout GCP : l'ID du projet le rend unique.
PROJET="$(gcloud config get-value project)"
if [ -z "$PROJET" ]; then
  echo "Erreur : aucun projet GCP configuré. Lancez : gcloud config set project <ID_DU_PROJET>" >&2
  exit 1
fi

BUCKET="tfstate-${GROUPE}-${PROJET}"

echo "Projet GCP : ${PROJET}"
echo "Bucket GCS : ${BUCKET}"
echo "Région     : ${REGION}"

# Active l'API Cloud Storage si ce n'est pas déjà fait.
gcloud services enable storage.googleapis.com --project="$PROJET"

# Crée le bucket avec accès uniforme (IAM) et blocage de tout accès public.
gcloud storage buckets create "gs://${BUCKET}" \
  --project="$PROJET" \
  --location="$REGION" \
  --uniform-bucket-level-access \
  --public-access-prevention

# Versionnement : permet de récupérer une version précédente de l'état.
gcloud storage buckets update "gs://${BUCKET}" --versioning

echo
echo "Terminé. Nom à reporter dans envs/dev/backend.tf et envs/test/backend.tf :"
echo "  bucket = \"${BUCKET}\""
