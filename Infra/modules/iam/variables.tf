variable "sqs_queue_arn" {
  description = "ARN of the main SQS queue"
  type        = string
}
variable "project" {
  description = "Name of the project"
  type        = string
}
variable "database_url_secret_arn" {
  description = "ARN of the application database URL secret"
  type        = string
}