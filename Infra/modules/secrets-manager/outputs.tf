output "database_url_secret_arn" {
  description = "ARN of the application database URL secret"
  value       = aws_secretsmanager_secret.dbs_url.arn
}