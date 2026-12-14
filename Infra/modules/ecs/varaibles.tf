variable "cluster_name" {
  description = "The name of the ECS cluster"
  type        = string
}
variable "tags" {
  description = "A map of tags to assign to the ECS cluster"
  type        = map(string)
}
variable "api_image" {
  description = "The Docker image for the API container"
  type        = string
}
variable "network_mode" {
  description = "The network mode for the ECS task definition"
  type        = string
  default     = "awsvpc"
}
variable "cpu" {
  description = "The CPU units for the ECS task definition"
  type        = string
  default     = "256"
}
variable "memory" {
  description = "The memory for the ECS task definition"
  type        = string
  default     = "512"
}
variable "api_port" {
  description = "The port for the ECS container"
  type        = number
  default     = 8080
}
variable "desired_count" {
  description = "The desired number of ECS tasks"
  type        = number
  default     = 1
}
variable "requires_compatibilities" {
  description = "The required compatibilities for the ECS task definition"
  type        = list(string)
  default     = ["FARGATE"]
}
variable "name_api" {
  description = "The name of the API container"
  type        = string
  default     = "api"
}
variable "name_worker" {
  description = "The name of the worker container"
  type        = string
  default     = "worker"
}
variable "worker_image" {
  description = "The Docker image for the worker container"
  type        = string
}
variable "worker_port" {
  description = "The port for the worker container"
  type        = number
  default     = 8090
}
variable "name_dashboard" {
  description = "The name of the dashboard container"
  type        = string
  default     = "dashboard"
}
variable "dashboard_port" {
  description = "The port for the dashboard container"
  type        = number
  default     = 8081
}
variable "dashboard_image" {
  description = "The Docker image for the dashboard container"
  type        = string
}
variable "essential" {
  description = "Whether the container is essential"
  type        = bool
  default     = true
}
variable "execution_role_arn" {
  description = "The ARN of the execution role for the ECS task definition"
  type        = string
}
variable "api_task_role_arn" {
  description = "The ARN of the task role for the API container"
  type        = string
}
variable "worker_task_role_arn" {
  description = "The ARN of the task role for the worker container"
  type        = string
}
variable "dashboard_task_role_arn" {
  description = "The ARN of the task role for the dashboard container"
  type        = string
}
variable "sqs_queue_url" {
  description = "The URL of the SQS queue"
  type        = string
}
variable "base_url" {
  description = "The base URL for the application"
  type        = string
}

variable "database_url_secret_arn" {
  description = "ARN of the application database URL secret"
  type        = string
}
variable "launch_type" {
  description = "The launch type for the ECS service"
  type        = string
  default     = "FARGATE"
}
variable "api_desired_count" {
  description = "The desired number of API ECS tasks"
  type        = number
  default     = 1
}
variable "worker_desired_count" {
  description = "The desired number of worker ECS tasks"
  type        = number
  default     = 1
}
variable "dashboard_desired_count" {
  description = "The desired number of dashboard ECS tasks"
  type        = number
  default     = 1
}
variable "api_target_group_arn" {
  description = "The ARN of the API target group"
  type        = string
}
variable "dashboard_target_group_arn" {
  description = "The ARN of the dashboard target group"
  type        = string
}
variable "private_subnet_ids" {
  description = "The IDs of the private subnets for the ECS service"
  type        = list(string)
}
variable "ecs_security_group_id" {
  description = "The IDs of the security groups for the ECS service"
  type        = string
}