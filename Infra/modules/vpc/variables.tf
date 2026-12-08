variable "aws_region" {
  description = "The AWS region to deploy resources in"
  type        = string
  default     = "eu-north-1"
}
variable "tag_name" {
  description = "The name tag for the resources"
  type        = string
  default     = "rg-url-shortener"
}
variable "vpc_id" {
  description = "The ID of the VPC"
  type        = string
  default     = "aws_vpc.RG_URL_Shortener_VPC.id"
}
variable "vpc_cidr" {
  description = "The CIDR block for the VPC"
  type        = string
  default     = "10.20.0.0/16"
}
variable "availability_zones" {
  description = "The availability zones for the VPC"
  type        = list(string)
  default     = ["eu-north-1a", "eu-north-1b"]
}
variable "public_subnet_tag" {
  description = "The name tag for the public subnets"
  type        = list(string)
  default     = ["rg-url-shortener-public-subnet-1a", "rg-url-shortener-public-subnet-1b"]
}
variable "private_subnet_tag" {
  description = "The name tag for the private subnets"
  type        = list(string)
  default     = ["rg-url-shortener-private-subnet-1a", "rg-url-shortener-private-subnet-1b"]
}
variable "private_subnet_data_tag" {
  description = "The name tag for the private data subnets"
  type        = list(string)
  default     = ["rg-url-shortener-private-data-subnet-1a", "rg-url-shortener-private-data-subnet-1b"]
}
variable "public_subnet_1a_cidr" {
  description = "The CIDR block for the public subnet in availability in eu-north-1a"
  type        = string
  default     = "10.20.0.0/24"
}
variable "public_subnet_1b_cidr" {
  description = "The CIDR block for the public subnet in availability in eu-north-1b"
  type        = string
  default     = "10.20.1.0/24"
}
variable "private_subnet_1a_cidr" {
  description = "The CIDR block for the private subnet in availability in eu-north-1a"
  type        = string
  default     = "10.20.10.0/24"
}
variable "private_subnet_1b_cidr" {
  description = "The CIDR block for the private subnet in availability in eu-north-1b"
  type        = string
  default     = "10.20.11.0/24"
}
variable "private_subnet_data_1a_cidr" {
  description = "The CIDR block for the private subnet for data in availability in eu-north-1a"
  type        = string
  default     = "10.20.20.0/24"
}
variable "private_subnet_data_1b_cidr" {
  description = "The CIDR block for the private subnet for data in availability in eu-north-1b"
  type        = string
  default     = "10.20.21.0/24"
}