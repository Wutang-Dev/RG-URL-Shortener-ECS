resource "aws_secretsmanager_secret" "dbs_url" {
  name        = "${var.project_name}-dbs-url"
  description = var.description
  tags        = var.tags
}
resource "aws_secretsmanager_secret_version" "dbs_url" {
  secret_id     = aws_secretsmanager_secret.dbs_url.id
  secret_string = var.database_url
}