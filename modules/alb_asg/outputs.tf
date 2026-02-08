output "alb_arn" {
  value       = aws_lb.reddit_alb.arn
  description = "ARN of the ALB"
}

output "alb_dns_name" {
  value       = aws_lb.reddit_alb.dns_name
  description = "DNS name of the ALB"
}

output "asg_name" {
  value       = aws_autoscaling_group.reddit_asg.name
  description = "Name of the Auto Scaling Group"
}

output "target_group_arn" {
  value       = aws_lb_target_group.reddit_tg.arn
  description = "ARN of the Target Group"
}

