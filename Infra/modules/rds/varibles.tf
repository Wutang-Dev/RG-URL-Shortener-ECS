variable "private_data_subnet_ids" {
  type = list(string)
}

variable "tag_name" {
  type = string
}

variable "db_engine" {
  type    = string
  default = "postgres"
}
variable "db_instance_class" {
  type    = string
  default = "db.t3.micro"
}

variable "db_allocated_storage" {
  type    = number
  default = 20
}
variable "db_username" {
  type    = string
  default = "rgadmin"
}
variable "db_name" {
  type    = string
  default = "rgurlshortener"
}
variable "rds_security_group_id" {
  type = string
}
variable "db_password" {
  description = "Persistent PostgreSQL master password"
  type        = string
  sensitive   = true
}