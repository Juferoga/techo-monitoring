variable "project_name" {
  description = "Nombre base del proyecto."
  type        = string
}

variable "environment" {
  description = "Ambiente de despliegue."
  type        = string
}

variable "ecs_cluster_name" {
  description = "Nombre del clúster ECS observado."
  type        = string
}

variable "ecs_services" {
  description = "Servicios ECS con alarmas de CPU y memoria."
  type        = list(string)
}

variable "lambda_functions" {
  description = "Funciones Lambda con alarmas de error."
  type        = list(string)
}

variable "dlq_names" {
  description = "Nombres de las colas SQS de mensajes muertos."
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

variable "alert_emails" {
  description = "Correos electrónicos que reciben las alertas del tema SNS."
  type        = list(string)
}

variable "alb_5xx_threshold" {
  description = "Umbral de errores 5xx del ALB."
  type        = number
}

variable "alb_latency_p95_seconds_threshold" {
  description = "Umbral de latencia p95 del ALB en segundos."
  type        = number
}

variable "ecs_cpu_threshold" {
  description = "Porcentaje máximo de CPU en servicios ECS."
  type        = number
}

variable "ecs_memory_threshold" {
  description = "Porcentaje máximo de memoria en servicios ECS."
  type        = number
}

variable "rds_cpu_threshold" {
  description = "Porcentaje máximo de CPU en RDS."
  type        = number
}

variable "rds_free_storage_bytes_threshold" {
  description = "Espacio libre mínimo en RDS en bytes."
  type        = number
}

variable "rds_connections_threshold" {
  description = "Número máximo de conexiones activas en RDS."
  type        = number
}

variable "alarm_evaluation_periods" {
  description = "Periodos de evaluación consecutivos para alarmas de infraestructura."
  type        = number
}
