output "ecs_log_group_names" {
  description = "Nombres de los grupos de registros CloudWatch por servicio ECS."
  value       = { for service, group in aws_cloudwatch_log_group.ecs : service => group.name }
}

output "ecs_log_group_arns" {
  description = "ARN de los grupos de registros CloudWatch por servicio ECS."
  value       = { for service, group in aws_cloudwatch_log_group.ecs : service => group.arn }
}

output "lambda_log_group_names" {
  description = "Nombres de los grupos de registros CloudWatch por función Lambda."
  value       = { for fn, group in aws_cloudwatch_log_group.lambda : fn => group.name }
}

output "lambda_log_group_arns" {
  description = "ARN de los grupos de registros CloudWatch por función Lambda."
  value       = { for fn, group in aws_cloudwatch_log_group.lambda : fn => group.arn }
}
