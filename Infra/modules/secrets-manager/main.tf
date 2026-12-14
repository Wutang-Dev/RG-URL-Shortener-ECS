resource "aws_secretsmanager_secret" "dbs_url" {
  name        = "${var.project_name}-dbs-url"
  description = var.description
  tags        = var.tags
}
