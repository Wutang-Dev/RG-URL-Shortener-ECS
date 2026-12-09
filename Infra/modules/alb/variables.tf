variable "tag_name" {
  description = "Name prefix used for ALB resources"
  type        = string
}

variable "alb_security_group_id" {
  description = "Security group ID for the ALB"
  type        = string
}

variable "public_subnet_ids" {
  description = "Public subnet IDs for the ALB"
  type        = list(string)
}
variable "load_balancer_type" {
  description = "Type of load balancer"
  type        = string
}

variable "enable_deletion_protection" {
  description = "Enable ALB deletion protection"
  type        = bool
}

variable "vpc_id" {
  description = "VPC ID for ALB target groups"
  type        = string
}

variable "acm_certificate_arn" {
  description = "ACM certificate ARN for HTTPS"
  type        = string
}
variable "alb_internal" {
  description = "Whether the ALB is internal"
  type        = bool
}
