resource "aws_ecs_cluster" "main" {
  name = var.cluster_name
  tags = var.tags
}
resource "aws_ecs_task_definition" "api" {
  family                   = "${var.cluster_name}-api"
  network_mode             = var.network_mode
  requires_compatibilities = var.requires_compatibilities
  cpu                      = var.cpu
  memory                   = var.memory
  execution_role_arn = var.execution_role_arn

  container_definitions = jsonencode([
    {
      name      = var.name_api
      image     = var.api_image
      essential = var.essential
      portMappings = [
        {
          containerPort = var.port
          hostPort      = var.port
        }
      ]
    }
  ])
}
resource "aws_ecs_task_definition" "worker" {
  family                   = "${var.cluster_name}-worker"
  network_mode             = var.network_mode
  requires_compatibilities = var.requires_compatibilities
  cpu                      = var.cpu
  memory                   = var.memory

  container_definitions = jsonencode([
    {
      name      = var.name_worker
      image     = var.worker_image
      essential = var.essential
    }
  ])
}
resource "aws_ecs_task_definition" "dashboard" {
  family                   = "${var.cluster_name}-dashboard"
  network_mode             = var.network_mode
  requires_compatibilities = var.requires_compatibilities
  cpu                      = var.cpu
  memory                   = var.memory

  container_definitions = jsonencode([
    {
      name      = var.name_dashboard
      image     = var.dashboard_image
      essential = var.essential
    }
  ])
}