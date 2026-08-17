# outputs.tf

output "alb_dns_name" {
  description = "Public DNS name of the load balancer — open this in a browser"
  value       = aws_lb.app.dns_name
}

output "rds_endpoint" {
  description = "RDS connection endpoint (reachable only from inside the VPC)"
  value       = aws_db_instance.main.endpoint
  sensitive   = true
}

output "vpc_id" {
  description = "ID of the created VPC"
  value       = aws_vpc.main.id
}

output "asg_name" {
  description = "Name of the Auto Scaling Group"
  value       = aws_autoscaling_group.app.name
}

output "sns_topic_arn" {
  description = "ARN of the SNS alerts topic"
  value       = aws_sns_topic.alerts.arn
}