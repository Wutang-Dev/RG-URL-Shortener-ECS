output "db_secret_arn" {
  description = "ARN of the RDS-managed master password secret"
  value       = aws_db_instance.rds_instance.master_user_secret[0].secret_arn
}