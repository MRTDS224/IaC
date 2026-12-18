# TP3 : Configuration automatisée avec Ansible (Parties 1 & 2)

Configuration idempotente et déploiement complet d'une stack **PostgreSQL + Streamlit** sur notre VM Ubuntu 24.04 hébergée sur **Google Cloud Platform** (`vam-tp2-g100`), avec **rôles Ansible**, **Ansible Vault** et script de déploiement unique (`deployer.sh`).

## Architecture et rôles

- **`common`** : paquets de base (`acl`, `curl`, `htop`, `ufw`), groupe `admins`, comptes `tahirou` et `moustapha`, clés SSH publiques, `sudo` sans mot de passe, pare-feu `ufw` (SSH autorisé avant activation).
- **`postgres`** : PostgreSQL 16 + `python3-psycopg2`, configuration `90-tp3.conf` via template Jinja2 + handler de redémarrage, utilisateur/base `tp3` (mot de passe chiffré dans Vault), création de la table `mesures` et chargement idempotent de `mesures.csv` (300 mesures).
- **`app`** : `python3-venv`, compte système `tp3app`, environnement Python (`/opt/tp3-app/venv`, `streamlit` + `psycopg[binary]`), fichier d'environnement `/etc/tp3-app.env` (`0600`, `diff: false`), service systemd `tp3-app` en écoute locale (`127.0.0.1:8501`).

## Arborescence

```text
tp3/
├── ansible/
│   ├── ansible.cfg
│   ├── requirements.yml
│   ├── site.yml
│   ├── inventory/
│   │   ├── hosts.yml                      # Généré depuis Terraform (groupes db et app)
│   │   └── group_vars/all/
│   │       ├── vars.yml                   # Variables du groupe
│   │       └── vault.yml                  # Mot de passe DB chiffré (Ansible Vault)
│   ├── roles/
│   │   ├── common/
│   │   ├── postgres/                      # Inclut tasks/donnees.yml et files/mesures.csv
│   │   └── app/                           # Inclut files/app.py et templates systemd/env
│   ├── files/cles/                        # Clés publiques SSH de l'équipe
│   └── scripts/
│       ├── generer-inventaire.sh
│       └── deployer.sh                    # Terraform + inventaire + SSH wait + Ansible
├── rapport/
│   ├── rapport_tp3_partie1.pdf            # Compte-rendu partie 1
│   └── rapport_tp3_partie2.pdf            # Compte-rendu partie 2
└── screenshots/
    ├── partie1/                           # Captures d'écran partie 1
    └── partie2/                           # Captures d'écran partie 2
```

## Utilisation

### Prérequis (hors dépôt)

Créer le fichier de mot de passe Ansible Vault (partagé entre membres du groupe hors Git) :

```bash
read -rsp "Mot de passe Vault : " P; echo "$P" > ~/.vault_pass_tp3; unset P
chmod 600 ~/.vault_pass_tp3
```

### Déploiement complet en une commande

Depuis `tp3/ansible/` :

```bash
bash scripts/deployer.sh dev
```

### Accéder au tableau de bord Streamlit

```bash
IP=$(terraform -chdir=../../tp2/gcp/envs/dev output -raw public_ip)
ssh -L 8501:localhost:8501 azureuser@$IP
# Ouvrir http://localhost:8501 dans le navigateur
```

### Destruction en fin de séance

```bash
terraform -chdir=../../tp2/gcp/envs/dev destroy
```

## Rapports

- [Rapport TP3 -- Partie 1](rapport/rapport_tp3_partie1.pdf)
- [Rapport TP3 -- Partie 2](rapport/rapport_tp3_partie2.pdf)
