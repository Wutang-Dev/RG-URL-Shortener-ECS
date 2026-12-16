variable "tag_name" {
  description = "The tag name for the VPC endpoints"
  type        = string
}
variable "region" {
  description = "The AWS region"
  type        = string
}
variable "vpc_id" {
  description = "The ID of the VPC"
  type        = string
}
variable "vpc_endpoints_sg_id" {
  description = "Security group ID for VPC interface endpoints"
  type        = string
}
variable "private_subnet_ids" {
  description = "The IDs of the private subnets"
  type        = list(string)
}
variable "vpc_endpoint_type" {
  description = "The type of the VPC endpoint"
  type        = string
  default     = "Interface"
}
variable "private_route_table_id" {
  description = "Private route table ID for the S3 gateway endpoint"
  type        = string
}