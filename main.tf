module "vpc" {
  source = "./modules/vpc"

  network_name        = "tf-network"
  public_subnet_name  = "tf-public-subnet"
  private_subnet_name = "tf-private-subnet"

  zone         = var.zone
  public_cidr  = "10.10.1.0/24"
  private_cidr = "10.10.2.0/24"
}

module "security" {
  source = "./modules/security"

  network_id = module.vpc.network_id
  ssh_access = var.ssh_access
}

module "compute" {
  source = "./modules/compute"

  zone                = var.zone
  vm_user             = var.vm_user
  ssh_public_key_path = var.ssh_public_key_path

  public_subnet_id  = module.vpc.public_subnet_id
  private_subnet_id = module.vpc.private_subnet_id

  bastion_sg_id = module.security.bastion_sg_id
  private_sg_id = module.security.private_sg_id
}

module "postgresql" {
  source = "./modules/postgresql"

  network_id        = module.vpc.network_id
  private_subnet_id = module.vpc.private_subnet_id
  zone              = var.zone

  pg_sg_id    = module.security.postgres_sg_id
  pg_password = var.pg_password
}