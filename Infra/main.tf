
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
module "alb" {
  source                     = "./modules/alb"
  tag_name                   = var.tag_name
  load_balancer_type         = var.alb_load_balancer_type
  alb_internal               = var.alb_internal
  alb_security_group_id      = module.security_groups.alb_sg_id
  public_subnet_ids          = module.vpc.public_subnet_ids
  enable_deletion_protection = var.alb_enable_deletion_protection
  vpc_id                     = module.vpc.vpc_id
  acm_certificate_arn        = module.acm.validated_certificate_arn
}
module "route53" {
  source          = "./modules/route53"
  domain_name     = var.domain_name
  alb_dns_name    = module.alb.alb_dns_name
  alb_zone_id     = module.alb.alb_zone_id
  app_domain_name = var.app_domain_name
}
module "acm" {
  source            = "./modules/acm"
  domain_name       = var.domain_name
  app_domain_name   = var.app_domain_name
  validation_method = var.validation_method
  route53_zone_id   = module.route53.hosted_zone_id
  managed_by        = var.managed_by
  project           = var.project
}
module "ecs" {
  source       = "./modules/ecs"
  cluster_name = "${var.project}-cluster"

  tags = {
    Name      = "${var.project}-cluster"
    Project   = var.project
    ManagedBy = var.managed_by
  }
}
