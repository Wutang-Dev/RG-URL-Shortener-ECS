variable "aws_region" {
  description = "AWS region for persistent infrastructure"
  type        = string
  default     = "eu-north-1"
}

variable "db_username" {
  description = "PostgreSQL master username"
  type        = string
  default     = "rgadmin"
}

variable "db_secret_name" {
  description = "Name of the persistent database credentials secret"
  type        = string
  default     = "rg-url-shortener-db-credentials"
}