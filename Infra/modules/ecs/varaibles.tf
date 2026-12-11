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
variable "port" {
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
variable "name_dashboard" {
  description = "The name of the dashboard container"
  type        = string
  default     = "dashboard"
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
