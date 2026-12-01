output "ecs_log_group_names" {
  description = "Mapa de nombres de grupos de registros CloudWatch para servicios ECS."
  value       = module.registros.ecs_log_group_names
}

output "lambda_log_group_names" {
  description = "Mapa de nombres de grupos de registros CloudWatch para funciones Lambda."
  value       = module.registros.lambda_log_group_names
}

output "alerts_topic_arn" {
  description = "ARN del tema SNS que recibe las notificaciones de alarma."
  value       = module.alarmas.alerts_topic_arn
}

output "alarm_arns" {
  description = "Mapa con los ARN de las alarmas CloudWatch creadas."
  value       = module.alarmas.alarm_arns
}

output "grafana_workspace_id" {
  description = "Identificador del espacio de trabajo de Amazon Managed Grafana."
  value       = module.tableros.grafana_workspace_id
}

output "grafana_workspace_endpoint" {
  description = "Punto de entrada HTTPS del espacio de trabajo de Amazon Managed Grafana."
  value       = module.tableros.grafana_workspace_endpoint
}

output "grafana_role_arn" {
  description = "ARN del rol IAM de solo lectura en CloudWatch usado por Grafana."
  value       = module.tableros.grafana_role_arn
}

output "platform_dashboard_name" {
  description = "Nombre del tablero CloudWatch de salud de la plataforma."
  value       = module.tableros.platform_dashboard_name
}
