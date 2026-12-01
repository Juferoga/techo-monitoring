variable "project_name" {
  description = "Nombre base del proyecto."
  type        = string
}

variable "environment" {
  description = "Ambiente de despliegue."
  type        = string
}

variable "aws_region" {
  description = "Región de AWS usada por los widgets del tablero CloudWatch."
  type        = string
}

variable "ecs_cluster_name" {
  description = "Nombre del clúster ECS."
  type        = string
}

variable "ecs_services" {
  description = "Servicios ECS mostrados en el tablero de salud."
  type        = list(string)
}

variable "lambda_functions" {
  description = "Funciones Lambda mostradas en el tablero de salud."
  type        = list(string)
}

variable "dlq_names" {
  description = "Colas de mensajes muertos SQS mostradas en el tablero."
  type        = list(string)
}

variable "alb_arn_suffix" {
  description = "Sufijo del ARN del ALB."
  type        = string
}

variable "rds_instance_identifier" {
  description = "Identificador de la instancia RDS PostgreSQL."
  type        = string
}

variable "metrics_namespace" {
  description = "Espacio de nombres base en CloudWatch para métricas de negocio y servicios."
  type        = string
}

variable "grafana_authentication_providers" {
  description = "Proveedores de autenticación de Amazon Managed Grafana."
  type        = list(string)
}

variable "grafana_version" {
  description = "Versión de Grafana solicitada."
  type        = string
}
