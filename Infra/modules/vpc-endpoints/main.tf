resource "aws_vpc_endpoint" "ecr_api" {
  vpc_id              = var.vpc_id
  service_name        = "com.amazonaws.${var.region}.ecr.api"
  vpc_endpoint_type   = var.vpc_endpoint_type
  security_group_ids  = [var.vpc_endpoints_sg_id]
  subnet_ids          = var.private_subnet_ids
  private_dns_enabled = true
  tags = {
    Name = "${var.tag_name}-ecr-api-endpoint"
  }
}
resource "aws_vpc_endpoint" "ecr_docker" {
  vpc_id              = var.vpc_id
  service_name        = "com.amazonaws.${var.region}.ecr.dkr"
  vpc_endpoint_type   = var.vpc_endpoint_type
  security_group_ids  = [var.vpc_endpoints_sg_id]
  subnet_ids          = var.private_subnet_ids
  private_dns_enabled = true
  tags = {
    Name = "${var.tag_name}-ecr-docker-endpoint"
  }
}
resource "aws_vpc_endpoint" "s3" {
  vpc_id            = var.vpc_id
  service_name      = "com.amazonaws.${var.region}.s3"
  vpc_endpoint_type = "Gateway"
  route_table_ids   = [var.private_route_table_id]
  tags = {
    Name = "${var.tag_name}-s3-endpoint"
  }
}
resource "aws_vpc_endpoint" "secrets_manager" {
  vpc_id              = var.vpc_id
  service_name        = "com.amazonaws.${var.region}.secretsmanager"
  vpc_endpoint_type   = var.vpc_endpoint_type
  security_group_ids  = [var.vpc_endpoints_sg_id]
  subnet_ids          = var.private_subnet_ids
  private_dns_enabled = true
  tags = {
    Name = "${var.tag_name}-secrets-manager-endpoint"
  }
}
resource "aws_vpc_endpoint" "sqs" {
  vpc_id              = var.vpc_id
  service_name        = "com.amazonaws.${var.region}.sqs"
  vpc_endpoint_type   = var.vpc_endpoint_type
  security_group_ids  = [var.vpc_endpoints_sg_id]
  subnet_ids          = var.private_subnet_ids
  private_dns_enabled = true
  tags = {
    Name = "${var.tag_name}-sqs-endpoint"
  }
}
resource "aws_vpc_endpoint" "cloudwatch_logs" {
  vpc_id              = var.vpc_id
  service_name        = "com.amazonaws.${var.region}.logs"
  vpc_endpoint_type   = var.vpc_endpoint_type
  security_group_ids  = [var.vpc_endpoints_sg_id]
  subnet_ids          = var.private_subnet_ids
  private_dns_enabled = true
  tags = {
    Name = "${var.tag_name}-cloudwatch-logs-endpoint"
  }
}