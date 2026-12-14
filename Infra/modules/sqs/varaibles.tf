variable "queue_name" {
  description = "The name of the SQS queue"
  type        = string
  default     = "rg-url-shortener-queue"
}

variable "deadletter_queue_name" {
  description = "The name of the SQS deadletter queue"
  type        = string
  default     = "rg-url-shortener-deadletter-queue"
}
variable "tags" {
  description = "A map of tags to assign to the SQS queues"
  type        = map(string)
}
variable "max_receive_count" {
  description = "The maximum number of times a message can be received before being sent to the deadletter queue"
  type        = number
  default     = 4
}

variable "message_retention_seconds" {
  description = "The number of seconds to retain a message in the queue"
  type        = number
  default     = 345600
}

variable "deadletter_message_retention_seconds" {
  description = "The number of seconds to retain a message in the deadletter queue"
  type        = number
  default     = 1209600
}

variable "visibility_timeout_seconds" {
  description = "The visibility timeout for the SQS queue"
  type        = number
  default     = 60
}

variable "receive_wait_time_seconds" {
  description = "The receive wait time for the SQS queue"
  type        = number
  default     = 10
}

variable "max_message_size" {
  description = "The maximum message size for the SQS queue"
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
