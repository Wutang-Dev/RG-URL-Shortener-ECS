output "queue_arn" {
  value = aws_sqs_queue.main.arn
}
output "deadletter_queue_arn" {
  value = aws_sqs_queue.deadletter.arn
}
output "queue_url" {
  value = aws_sqs_queue.main.url
}
output "deadletter_queue_url" {
  value = aws_sqs_queue.deadletter.url
}