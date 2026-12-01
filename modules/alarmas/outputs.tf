output "alerts_topic_arn" {
  description = "ARN del tema SNS para alertas de CloudWatch."
  value       = aws_sns_topic.alerts.arn
}

output "alarm_arns" {
  description = "Mapa consolidado de ARN de alarmas CloudWatch."
  value = merge(
    { for k, a in aws_cloudwatch_metric_alarm.dlq_messages : "dlq_${k}" => a.arn },
    { for k, a in aws_cloudwatch_metric_alarm.ecs_cpu_high : "ecs_cpu_${k}" => a.arn },
    { for k, a in aws_cloudwatch_metric_alarm.ecs_memory_high : "ecs_memory_${k}" => a.arn },
    { for k, a in aws_cloudwatch_metric_alarm.lambda_errors : "lambda_errors_${k}" => a.arn },
    {
      alb_elb_5xx          = aws_cloudwatch_metric_alarm.alb_elb_5xx.arn
      alb_target_5xx       = aws_cloudwatch_metric_alarm.alb_target_5xx.arn
      alb_latency_p95      = aws_cloudwatch_metric_alarm.alb_latency_p95.arn
      rds_cpu_high         = aws_cloudwatch_metric_alarm.rds_cpu_high.arn
      rds_free_storage_low = aws_cloudwatch_metric_alarm.rds_free_storage_low.arn
      rds_connections_high = aws_cloudwatch_metric_alarm.rds_connections_high.arn
    }
  )
}
