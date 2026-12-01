variable "project_name" {
  description = "Nombre base del proyecto."
  type        = string
}

variable "environment" {
  description = "Ambiente de despliegue."
  type        = string
}

variable "ecs_services" {
  description = "Servicios ECS que requieren grupo de registros y filtro de errores."
  type        = list(string)
}

variable "lambda_functions" {
  description = "Funciones Lambda que requieren grupo de registros y filtro de errores."
  type        = list(string)
}

variable "log_retention_in_days" {
  description = "Días de retención en CloudWatch Logs."
  type        = number
}

variable "metrics_namespace" {
  description = "Espacio de nombres base en CloudWatch para métricas derivadas de registros."
  type        = string
}
