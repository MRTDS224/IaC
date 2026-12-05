module "network" {
  source = "../../modules/network"

  prefix         = local.prefix
  region         = var.region
  subnet_cidr    = var.subnet_cidr
  allowed_ssh_ip = var.allowed_ssh_ip
}

module "vm" {
  source = "../../modules/vm"

  prefix         = local.prefix
  region         = var.region
  zone           = var.zone
  subnet_id      = module.network.subnet_id
  ssh_tag        = module.network.ssh_tag
  machine_type   = var.machine_type
  admin_username = var.admin_username
  ssh_public_key = file("~/.ssh/id_rsa.pub")
  labels         = { env = "test" }
}