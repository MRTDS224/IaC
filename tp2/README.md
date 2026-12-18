# TP2 : Terraform sur Google Cloud Platform (Parties 1 & 2)

Configuration Terraform permettant de déployer des environnements isolés (`dev` et `test`) sur **Google Cloud Platform** (`europe-west9`, Paris) à partir de modules réutilisables et d'un état distant stocké dans **Google Cloud Storage (GCS)** avec verrouillage natif.

## Architecture déployée

Pour chaque environnement (`dev` et `test`), Terraform déploie **5 ressources** :
- un réseau VPC personnalisé (`google_compute_network`) ;
- un sous-réseau dédié (`10.0.1.0/24` en `dev`, `10.1.0.0/24` en `test`) ;
- une règle de pare-feu entrante autorisant uniquement SSH (TCP/22) depuis notre IP publique, ciblée par tag réseau ;
- une adresse IP externe statique régionale (`google_compute_address`) ;
- une machine virtuelle Ubuntu 24.04 LTS `e2-micro` (`google_compute_instance`) avec injection de la clé SSH via `metadata.ssh-keys`.

## Arborescence

```text
tp2/
├── gcp/
│   ├── scripts/
│   │   └── creer-stockage-etat.sh   # Création du bucket GCS pour l'état distant
│   ├── modules/
│   │   ├── network/                 # VPC, sous-réseau, pare-feu SSH
│   │   └── vm/                      # Image Ubuntu, IP statique, instance Compute Engine
│   └── envs/
│       ├── dev/                     # Environnement dev (état : dev/default.tfstate)
│       └── test/                    # Environnement test (état : test/default.tfstate)
├── rapport/
│   ├── rapport_tp2.pdf              # Compte-rendu partie 1
│   └── rapport_tp2_partie2.pdf      # Compte-rendu partie 2
└── screenshots/                     # Captures d'écran (parties 1 et 2)
```

## Prérequis

- [Google Cloud CLI (`gcloud`)](https://cloud.google.com/sdk/docs/install) authentifiée :
  ```bash
  gcloud auth login
  gcloud config set project <ID_DU_PROJET>
  gcloud auth application-default login
  gcloud services enable compute.googleapis.com storage.googleapis.com
  ```
- [Terraform](https://developer.hashicorp.com/terraform/install) (`>= 1.6`)
- Une paire de clés SSH (`~/.ssh/id_rsa.pub`)

## Utilisation

### 1. Créer le bucket d'état distant (une seule fois)

```bash
cd gcp
bash scripts/creer-stockage-etat.sh g100
```

Reporter le nom du bucket affiché dans `envs/dev/backend.tf` et `envs/test/backend.tf`, puis renseigner `project_id`, `groupe` et `allowed_ssh_ip` dans les fichiers `terraform.tfvars`.

### 2. Déployer un environnement (`dev` ou `test`)

```bash
cd gcp/envs/dev   # ou gcp/envs/test
terraform init
terraform plan
terraform apply
```

Connexion SSH à la VM déployée :

```bash
ssh azureuser@$(terraform output -raw public_ip)
```

### 3. Détruire l'infrastructure

```bash
cd gcp/envs/test && terraform destroy
cd ../dev && terraform destroy
```

*(Le bucket GCS hébergeant les états est géré hors de Terraform et reste conservé.)*

## Rapports

- [Rapport TP2 -- Partie 1](rapport/rapport_tp2.pdf)
- [Rapport TP2 -- Partie 2](rapport/rapport_tp2_partie2.pdf)
