data "aws_secretsmanager_secret_version" "db_credentials" {
  secret_id = "arn:aws:secretsmanager:eu-north-1:345471468677:secret:rg-url-shortener-db-credentials-muVTqw"
}
locals {
  db_credentials = jsondecode(
    data.aws_secretsmanager_secret_version.db_credentials.secret_string
  )
}
locals {
  database_url = "postgresql://${local.db_credentials.username}:${urlencode(local.db_credentials.password)}@${module.rds.db__endpoint}/${module.rds.db_name}"
}
module "vpc" {
  source             = "./modules/vpc"
  vpc_cidr           = var.vpc_cidr
  availability_zones = var.availability_zones
}
module "security_groups" {
  source   = "./modules/security-groups"
  vpc_id   = module.vpc.vpc_id
  tag_name = var.tag_name
}
module "vpc_endpoints" {
  source                 = "./modules/vpc-endpoints"
  tag_name               = var.tag_name
  region                 = var.aws_region
  vpc_id                 = module.vpc.vpc_id
  vpc_endpoints_sg_id    = module.security_groups.vpc_endpoints_sg_id
  private_subnet_ids     = module.vpc.private_subnet_ids
  private_route_table_id = module.vpc.private_route_table_id
}
module "rds" {
  source                  = "./modules/rds"
  private_data_subnet_ids = module.vpc.private_data_subnet_ids
  rds_security_group_id   = module.security_groups.rds_sg_id
  tag_name                = var.tag_name
  db_username             = local.db_credentials.username
  db_password             = local.db_credentials.password
}
module "sqs" {
  source                               = "./modules/sqs"
  queue_name                           = var.queue_name
  deadletter_queue_name                = var.deadletter_queue_name
  max_receive_count                    = var.max_receive_count
  message_retention_seconds            = var.message_retention_seconds
  deadletter_message_retention_seconds = var.deadletter_message_retention_seconds
  visibility_timeout_seconds           = var.visibility_timeout_seconds
  receive_wait_time_seconds            = var.receive_wait_time_seconds
  max_message_size                     = var.max_message_size
  delay_seconds                        = var.delay_seconds
  sqs_managed_sse_enabled              = var.sqs_managed_sse_enabled
  tags                                 = var.tags
}
module "iam" {
  source                  = "./modules/iam"
  project                 = var.project
  sqs_queue_arn           = module.sqs.queue_arn
  database_url_secret_arn = module.secrets_manager.database_url_secret_arn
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
module "alb" {
  source                     = "./modules/alb"
  load_balancer_type         = var.alb_load_balancer_type
  alb_internal               = var.alb_internal
  alb_security_group_id      = module.security_groups.alb_sg_id
  public_subnet_ids          = module.vpc.public_subnet_ids
  enable_deletion_protection = var.alb_enable_deletion_protection
  vpc_id                     = module.vpc.vpc_id
  acm_certificate_arn        = module.acm.validated_certificate_arn
  tag_name                   = var.tag_name
}
module "route53" {
  source          = "./modules/route53"
  domain_name     = var.domain_name
  alb_dns_name    = module.alb.alb_dns_name
  alb_zone_id     = module.alb.alb_zone_id
  app_domain_name = var.app_domain_name
}

module "ecs" {
  source                     = "./modules/ecs"
  cluster_name               = "${var.project}-cluster"
  api_image                  = var.api_image
  worker_image               = var.worker_image
  dashboard_image            = var.dashboard_image
  execution_role_arn         = module.iam.ecs_execution_role_arn
  api_task_role_arn          = module.iam.api_task_role_arn
  worker_task_role_arn       = module.iam.worker_task_role_arn
  dashboard_task_role_arn    = module.iam.dashboard_task_role_arn
  sqs_queue_url              = module.sqs.queue_url
  base_url                   = "https://${var.app_domain_name}"
  database_url_secret_arn    = module.secrets_manager.database_url_secret_arn
  tags                       = var.tags
  ecs_security_group_id      = module.security_groups.ecs_sg_id
  private_subnet_ids         = module.vpc.private_subnet_ids
  api_target_group_arn       = module.alb.api_target_group_arn
  dashboard_target_group_arn = module.alb.dashboard_target_group_arn
  depends_on                 = [module.vpc_endpoints]

}
module "secrets_manager" {
  source       = "./modules/secrets-manager"
  database_url = local.database_url
  project_name = var.project
  tags         = var.tags
}


