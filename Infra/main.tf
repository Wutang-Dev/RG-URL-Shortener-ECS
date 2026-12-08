module "vpc" {
  source             = "./modules/vpc"
  vpc_cidr           = var.vpc_cidr
  availability_zones = var.availability_zones
}
module "rds" {
  source                  = "./modules/rds"
  private_data_subnet_ids = module.vpc.private_data_subnet_ids
  rds_security_group_id   = module.security_groups.rds_sg_id
  tag_name                = var.tag_name
}
module "security_groups" {
  source   = "./modules/security-groups"
  tag_name = var.tag_name
  vpc_id   = module.vpc.vpc_id
}