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
variable "tag_name" {
  description = "The tag name for resources"
  type        = string
  default     = "rg-url-shortener"
}
variable "domain_name" {
  description = "The existing Route 53 hosted zone domain"
  type        = string
  default     = "rginfralabs.co.uk"
}

variable "app_domain_name" {
  description = "The domain name for the ECS Lab Tracker application"
  type        = string
  default     = "rg-url-shortener.rginfralabs.co.uk"
}

variable "alb_internal" {
  description = "Whether the ALB is internal"
  type        = bool
  default     = false
}
variable "alb_load_balancer_type" {
  description = "Type of load balancer"
  type        = string
  default     = "application"
}

variable "alb_enable_deletion_protection" {
  description = "Enable ALB deletion protection"
  type        = bool
  default     = false
}
variable "validation_method" {
  description = "ACM certificate validation method"
  type        = string
  default     = "DNS"
}

variable "managed_by" {
  description = "Entity managing the resources"
  type        = string
  default     = "Terraform"
}

variable "project" {
  description = "Project name"
  type        = string
  default     = "rg-url-shortener-ecs"
}