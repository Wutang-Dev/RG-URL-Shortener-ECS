output "certificate_arn" {
  description = "The ARN of the ACM certificate"
  value       = aws_acm_certificate.acm_certificate.arn
}

output "certificate_id" {
  description = "The ID of the ACM certificate"
  value       = aws_acm_certificate.acm_certificate.id
}

output "certificate_domain_name" {
  description = "The domain name associated with the ACM certificate"
  value       = aws_acm_certificate.acm_certificate.domain_name
}

output "domain_validation_options" {
  description = "DNS validation records required for the ACM certificate"
  value       = aws_acm_certificate.acm_certificate.domain_validation_options
}

output "validated_certificate_arn" {
  description = "The ARN of the validated ACM certificate"
  value       = aws_acm_certificate_validation.acm_certificate_validation.certificate_arn
}