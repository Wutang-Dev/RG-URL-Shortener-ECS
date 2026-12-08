output "vpc_id" {
  description = "The ID of the VPC"
  value       = aws_vpc.RG_URL_Shortener_VPC.id
}
output "public_subnet_ids" {
  description = "The IDs of the public subnets"
  value       = [for subnet in aws_subnet.public : subnet.id]
}
output "private_subnet_ids" {
  description = "The IDs of the private subnets"
  value       = [for subnet in aws_subnet.private : subnet.id]
}
output "private_data_subnet_ids" {
  description = "The IDs of the private data subnets"
  value       = [for subnet in aws_subnet.private_data : subnet.id]
}
