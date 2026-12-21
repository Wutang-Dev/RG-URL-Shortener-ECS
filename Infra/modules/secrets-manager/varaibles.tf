variable "description" {
  description = "The description for the database URL secret"
  type        = string
  default     = "Application PostgreSQL connection string"
}
variable "project_name" {
  description = "The name of the project"
  type        = string
}
variable "tags" {
  description = "The tags to apply to the secret"
  type        = map(string)
}
variable "database_url" {
  description = "PostgreSQL connection string for the application"
  type        = string
  sensitive   = true
}