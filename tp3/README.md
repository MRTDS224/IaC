# TP3 : Configuration automatisée avec Ansible

Configuration idempotente de notre VM Ubuntu 24.04 déployée sur **Google Cloud Platform** (`vam-tp2-g100`) avec **Ansible**.

## Arborescence

```text
tp3/
├── partie1/
│   ├── ansible.cfg
│   ├── site.yml                     # Playbook : configuration de base + PostgreSQL
│   ├── inventory/
│   │   ├── hosts.yml                # Généré depuis Terraform
│   │   └── group_vars/              # Variables all.yml et db.yml
│   ├── templates/tp3.conf.j2        # Modèle de configuration PostgreSQL
│   ├── files/cles/                  # Clés publiques SSH de l'équipe
│   └── scripts/generer-inventaire.sh
├── rapport/
│   └── rapport_tp3_partie1.pdf      # Compte-rendu partie 1
└── screenshots/
    └── partie1/                     # Captures d'écran partie 1
```

## Utilisation (Partie 1)

Depuis `tp3/partie1/` (une fois la VM `dev` du TP2 déployée) :

```bash
# Générer l'inventaire depuis l'état Terraform de dev
bash scripts/generer-inventaire.sh ../../tp2/gcp/envs/dev vam-tp2-g100

# Vérifier l'inventaire et la connectivité
ansible-inventory --graph
ansible all -m ansible.builtin.ping

# Appliquer le playbook (idempotent : changed=0 au 2e passage)
ansible-playbook site.yml
```

## Rapports

- [Rapport TP3 -- Partie 1](rapport/rapport_tp3_partie1.pdf)
