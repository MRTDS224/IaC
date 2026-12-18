#!/usr/bin/env bash
# Crée ou met à jour un environnement avec Terraform, puis le configure avec Ansible.
# Avec l'argument local, saute Terraform et l'inventaire : la machine est déjà
# décrite dans inventory/hosts.yml (VM locale, serveur sur site ou WSL).
# À lancer depuis tp3/ansible : bash scripts/deployer.sh [dev|test|local]
set -euo pipefail

ENV="${1:-dev}"
ENV_DIR="../../tp2/gcp/envs/${ENV}"
HOTE="vam-tp2-g100"

if [ "$ENV" != "local" ]; then
  echo "== Terraform : environnement ${ENV}"
  terraform -chdir="$ENV_DIR" init
  terraform -chdir="$ENV_DIR" apply -auto-approve

  echo "== Inventaire"
  bash scripts/generer-inventaire.sh "$ENV_DIR" "$HOTE"

  # Si GCP réattribue la même IP à une nouvelle VM, sa clé d'hôte SSH change :
  # on purge l'ancienne empreinte de known_hosts pour éviter un blocage.
  IP=$(terraform -chdir="$ENV_DIR" output -raw public_ip)
  ssh-keygen -R "$IP" 2>/dev/null || true
fi

echo "== Attente de la connexion SSH"
ansible all -m ansible.builtin.wait_for_connection -a "timeout=180"

echo "== Ansible"
ansible-galaxy collection install -r requirements.yml
ansible-playbook site.yml