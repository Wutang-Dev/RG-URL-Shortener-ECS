output "alb_arn" {
  value = aws_lb.alb.arn
}
output "alb_dns_name" {
  value = aws_lb.alb.dns_name
}
output "alb_security_groups" {
  value = aws_lb.alb.security_groups
}
output "alb_zone_id" {
  value = aws_lb.alb.zone_id
}
output "api_target_group_arn" {
  value = aws_lb_target_group.app["api"].arn
}
output "dashboard_target_group_arn" {
  value = aws_lb_target_group.app["dashboard"].arn
}
output "alb_name" {
  description = "Name of the Application Load Balancer"
  value       = aws_lb.alb.name
}
