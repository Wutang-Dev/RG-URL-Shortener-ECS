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
  execution_role_arn       = var.execution_role_arn
  task_role_arn            = var.api_task_role_arn
  container_definitions = jsonencode([
    {
      name      = var.name_api
      image     = var.api_image
      essential = var.essential
      portMappings = [
        {
          containerPort = var.api_port
          hostPort      = var.api_port
        }
      ]
      secrets = [
        {
          name      = "DATABASE_URL"
          valueFrom = var.database_url_secret_arn
        }
      ]
      environment = [
        {
          name  = "SQS_QUEUE_URL"
          value = var.sqs_queue_url
        },
        {
          name  = "BASE_URL"
          value = var.base_url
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
  execution_role_arn       = var.execution_role_arn
  task_role_arn            = var.worker_task_role_arn

  container_definitions = jsonencode([
    {
      name      = var.name_worker
      image     = var.worker_image
      essential = var.essential
      portMappings = [
        {
          containerPort = var.worker_port
        }
      ]
      secrets = [
        {
          name      = "DATABASE_URL"
          valueFrom = var.database_url_secret_arn
        }
      ]
      environment = [
        {
          name  = "SQS_QUEUE_URL"
          value = var.sqs_queue_url
        }
      ]
    }
  ])
}
resource "aws_ecs_task_definition" "dashboard" {
  family                   = "${var.cluster_name}-dashboard"
  network_mode             = var.network_mode
  requires_compatibilities = var.requires_compatibilities
  cpu                      = var.cpu
  memory                   = var.memory
  execution_role_arn       = var.execution_role_arn
  task_role_arn            = var.dashboard_task_role_arn
  container_definitions = jsonencode([
    {
      name      = var.name_dashboard
      image     = var.dashboard_image
      essential = var.essential
      portMappings = [
        {
          containerPort = var.dashboard_port
          hostPort      = var.dashboard_port
        }
      ]
      secrets = [
        {
          name      = "DATABASE_URL"
          valueFrom = var.database_url_secret_arn
        }
      ]

    }
  ])
}
resource "aws_ecs_service" "api" {
  name            = "${var.cluster_name}-api"
  cluster         = aws_ecs_cluster.main.id
  task_definition = aws_ecs_task_definition.api.arn
  desired_count   = var.api_desired_count
  launch_type     = var.launch_type
  load_balancer {
    target_group_arn = var.api_target_group_arn
    container_name   = var.name_api
    container_port   = var.api_port
  }
  network_configuration {
    subnets          = var.private_subnet_ids
    security_groups  = [var.ecs_security_group_id]
    assign_public_ip = false
  }
}
resource "aws_ecs_service" "worker" {
  name            = "${var.cluster_name}-worker"
  cluster         = aws_ecs_cluster.main.id
  task_definition = aws_ecs_task_definition.worker.arn
  desired_count   = var.worker_desired_count
  launch_type     = var.launch_type
  network_configuration {
    subnets          = var.private_subnet_ids
    security_groups  = [var.ecs_security_group_id]
    assign_public_ip = false
  }
}
resource "aws_ecs_service" "dashboard" {
  name            = "${var.cluster_name}-dashboard"
  cluster         = aws_ecs_cluster.main.id
  task_definition = aws_ecs_task_definition.dashboard.arn
  desired_count   = var.dashboard_desired_count
  launch_type     = var.launch_type
  load_balancer {
    target_group_arn = var.dashboard_target_group_arn
    container_name   = var.name_dashboard
    container_port   = var.dashboard_port
  }
  network_configuration {
    subnets          = var.private_subnet_ids
    security_groups  = [var.ecs_security_group_id]
    assign_public_ip = false
  }
}
