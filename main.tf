module "networking" {
  source = "./modules/networking"

  vpc_cidr            = var.vpc_cidr
  public_subnet_cidrs = var.public_subnet_cidrs
  environment         = var.environment
}

module "compute" {
  source = "./modules/compute"

  vpc_id            = module.networking.vpc_id
  subnet_ids        = module.networking.subnet_ids
  security_group_id = module.networking.security_group_id
  instance_type     = var.instance_type
  ami_id            = var.ami_id
  environment       = var.environment
}
