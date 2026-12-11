variable "sqs_queue_arn" {
  description = "ARN of the main SQS queue"
  type        = string
}
variable "project" {
  description = "Name of the project"
  type        = string
}
variable "db_secret_arn" {
  description = "The ARN of the database secret in AWS Secrets Manager"
  type        = string
}