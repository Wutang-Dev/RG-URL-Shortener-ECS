output "vpc_id" {
  value = module.vpc.vpc_id
}
output "public_subnet_ids" {
  value = module.vpc.public_subnet_ids
}
output "private_subnet_ids" {
  value = module.vpc.private_subnet_ids
}
output "private_data_subnet_ids" {
  value = module.vpc.private_data_subnet_ids
}
output "rds_security_group_id" {
  value = module.security_groups.rds_sg_id
}
output "validated_certificate_arn" {
  description = "ARN of the validated ACM certificate"
  value       = module.acm.validated_certificate_arn
}
output "app_domain_name" {
  description = "Application domain name for the ACM certificate"
  value       = var.app_domain_name
}
output "alb_dns_name" {
  description = "DNS name of the ALB"
  value       = module.alb.alb_dns_name
}
output "alb_zone_id" {
  description = "Zone ID of the ALB"
  value       = module.alb.alb_zone_id
}