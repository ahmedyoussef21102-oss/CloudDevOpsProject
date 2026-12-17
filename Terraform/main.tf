module "network" {
  source = "./modules/network"

  project_name         = var.project_name
  availability_zones   = var.availability_zones
  vpc_cidr             = var.vpc_cidr
  public_subnet_cidrs  = var.public_subnet_cidrs
  private_subnet_cidrs = var.private_subnet_cidrs
  enable_nat_gateway   = var.enable_nat_gateway
  admin_cidr           = var.admin_cidr
}

module "ecr" {
  source = "./modules/ecr"

  project_name = var.project_name
  repositories = var.ecr_repositories
}

module "server" {
  source = "./modules/server"

  project_name        = var.project_name
  vpc_id              = module.network.vpc_id
  subnet_id           = module.network.public_subnet_ids[0]
  ami_id              = var.jenkins_ami_id
  instance_type       = var.jenkins_instance_type
  admin_cidr          = var.admin_cidr
  ecr_repository_arns = values(module.ecr.repository_arns)
}
