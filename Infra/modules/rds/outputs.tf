output "db_secret_arn" {
  description = "ARN of the RDS-managed master password secret"
  value       = aws_db_instance.rds_instance.master_user_secret[0].secret_arn
}
output "db__endpoint" {
  description = "Endpoint of the RDS instance"
  value       = aws_db_instance.rds_instance.endpoint
}
output "db_port" {
  description = "Port of the RDS instance"
  value       = aws_db_instance.rds_instance.port
}
output "db_name" {
  description = "Name of the RDS database"
  value       = aws_db_instance.rds_instance.db_name
}
output "db_username" {
  description = "Username of the RDS database"
  value       = aws_db_instance.rds_instance.username
}