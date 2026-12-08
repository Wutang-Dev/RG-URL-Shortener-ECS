variable "aws_region" {
  description = "The AWS region to deploy resources in"
  type        = string
  default     = "eu-north-1"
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