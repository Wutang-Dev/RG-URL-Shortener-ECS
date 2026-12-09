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
