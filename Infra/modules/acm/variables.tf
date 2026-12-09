variable "validation_method" {
  description = "The validation method for the ACM certificate"
  type        = string
  default     = "DNS"
}
variable "domain_name" {
  description = "The domain name for the ACM certificate"
  type        = string
}
variable "managed_by" {
  description = "The entity managing the resources"
  type        = string
  default     = "Terraform"
}
variable "project" {
  description = "The project name"
  type        = string
  default     = "rg-url-shortener-ecs"
}
variable "route53_zone_id" {
  description = "The ID of the Route 53 hosted zone"
  type        = string
}
variable "app_domain_name" {
  description = "Application domain name for the ACM certificate"
  type        = string
}