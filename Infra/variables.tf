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
variable "queue_name" {
  description = "The name of the SQS queue"
  type        = string
  default     = "rg-url-shortener-queue"
}
variable "deadletter_queue_name" {
  description = "The name of the deadletter SQS queue"
  type        = string
  default     = "rg-url-shortener-deadletter-queue"
}
variable "max_receive_count" {
  description = "The maximum number of times a message can be received before being sent to the deadletter queue"
  type        = number
  default     = 5
}
variable "message_retention_seconds" {
  description = "The message retention period for the SQS queue in seconds"
  type        = number
  default     = 1209600
}

variable "deadletter_message_retention_seconds" {
  description = "The message retention period for the deadletter SQS queue in seconds"
  type        = number
  default     = 1209600
}

variable "visibility_timeout_seconds" {
  description = "The visibility timeout for the SQS queue in seconds"
  type        = number
  default     = 30
}

variable "receive_wait_time_seconds" {
  description = "The receive wait time for the SQS queue in seconds"
  type        = number
  default     = 0
}

variable "max_message_size" {
  description = "The maximum message size for the SQS queue in bytes"
  type        = number
  default     = 262144
}

variable "delay_seconds" {
  description = "The delay seconds for the SQS queue"
  type        = number
  default     = 0
}

variable "sqs_managed_sse_enabled" {
  description = "Whether to enable SQS managed SSE"
  type        = bool
  default     = true
}
variable "api_image" {
  description = "The Docker image for the API container"
  type        = string
}
variable "worker_image" {
  description = "The Docker image for the worker container"
  type        = string
}
variable "dashboard_image" {
  description = "The Docker image for the dashboard container"
  type        = string
}
variable "tag_name" {
  description = "Tag name to apply to resources"
  type        = string
  default     = "rg-url-shortener"
}
variable "tags" {
  description = "Tags to apply to resources"
  type        = map(string)
  default = {
    Project   = "rg-url-shortener-ecs"
    ManagedBy = "Terraform"
  }
}