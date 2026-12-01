output "grafana_workspace_id" {
  description = "Identificador del espacio de trabajo de Amazon Managed Grafana."
  value       = aws_grafana_workspace.main.id
}

output "grafana_workspace_endpoint" {
  description = "Punto de entrada HTTPS del espacio de trabajo de Amazon Managed Grafana."
  value       = aws_grafana_workspace.main.endpoint
}

output "grafana_role_arn" {
  description = "ARN del rol IAM de solo lectura en CloudWatch."
  value       = aws_iam_role.grafana_cloudwatch.arn
}

output "platform_dashboard_name" {
  description = "Nombre del tablero CloudWatch de salud de la plataforma."
  value       = aws_cloudwatch_dashboard.platform_health.dashboard_name
}

output "platform_dashboard_arn" {
  description = "ARN del tablero CloudWatch de salud de la plataforma."
  value       = aws_cloudwatch_dashboard.platform_health.dashboard_arn
}
