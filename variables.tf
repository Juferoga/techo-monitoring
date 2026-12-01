variable "project_name" {
  description = "Nombre base del proyecto para prefijos y etiquetas."
  type        = string
  default     = "techo"
}

variable "environment" {
  description = "Ambiente de despliegue: dev, staging o prod."
  type        = string

  validation {
    condition     = contains(["dev", "staging", "prod"], var.environment)
    error_message = "El ambiente debe ser dev, staging o prod."
  }
}

variable "aws_region" {
  description = "Región de AWS donde se definen los recursos de observabilidad."
  type        = string
  default     = "us-east-1"
}

variable "ecs_cluster_name" {
  description = "Nombre del clúster ECS observado."
  type        = string
}

variable "ecs_services" {
  description = "Lista de servicios ECS con grupo de registros y alarmas de cómputo."
  type        = list(string)
  default = [
    "web",
    "admin",
    "portal-api",
    "admin-api",
    "contracts",
    "payments",
    "maintenance",
    "bot",
    "notifications",
  ]
}

variable "lambda_functions" {
  description = "Funciones Lambda observadas por registros y alarmas de error."
  type        = list(string)
  default = [
    "techo-reminders",
    "techo-receipts",
  ]
}

variable "dlq_names" {
  description = "Colas de mensajes muertos SQS vigiladas por alarmas."
  type        = list(string)
  default = [
    "techo-notification-events-dlq",
    "techo-receipt-requests-dlq",
    "techo-receipt-results-dlq",
  ]
}

variable "alb_arn_suffix" {
  description = "Sufijo del ARN del Application Load Balancer para dimensiones de CloudWatch."
  type        = string
}

variable "rds_instance_identifier" {
  description = "Identificador de la instancia RDS PostgreSQL observada."
  type        = string
}

variable "log_retention_in_days" {
  description = "Días de retención para los grupos de registros en CloudWatch Logs."
  type        = number

  validation {
    condition     = contains([1, 3, 5, 7, 14, 30, 60, 90, 120, 150, 180, 365, 400, 545, 731, 1096, 1827, 2192, 2557, 2922, 3288, 3653], var.log_retention_in_days)
    error_message = "La retención debe ser un valor admitido por CloudWatch Logs."
  }
}

variable "alert_emails" {
  description = "Correos electrónicos suscritos al tema SNS de alertas."
  type        = list(string)
  default     = []
}

variable "alb_5xx_threshold" {
  description = "Umbral de errores 5xx del ALB en un periodo de evaluación."
  type        = number
  default     = 5
}

variable "alb_latency_p95_seconds_threshold" {
  description = "Umbral de latencia p95 del ALB en segundos."
  type        = number
  default     = 1.5
}

variable "ecs_cpu_threshold" {
  description = "Porcentaje máximo de CPU en servicios ECS antes de disparar alarma."
  type        = number
  default     = 80
}

variable "ecs_memory_threshold" {
  description = "Porcentaje máximo de memoria en servicios ECS antes de disparar alarma."
  type        = number
  default     = 80
}

variable "rds_cpu_threshold" {
  description = "Porcentaje máximo de CPU en RDS antes de disparar alarma."
  type        = number
  default     = 80
}

variable "rds_free_storage_bytes_threshold" {
  description = "Espacio libre mínimo en RDS expresado en bytes."
  type        = number
  default     = 5368709120
}

variable "rds_connections_threshold" {
  description = "Número máximo de conexiones activas en RDS antes de disparar alarma."
  type        = number
  default     = 150
}

variable "alarm_evaluation_periods" {
  description = "Periodos consecutivos de evaluación para alarmas de infraestructura."
  type        = number
  default     = 2
}

variable "grafana_authentication_providers" {
  description = "Proveedores de autenticación habilitados en Amazon Managed Grafana."
  type        = list(string)
  default     = ["AWS_SSO"]
}

variable "grafana_version" {
  description = "Versión de Grafana solicitada para el espacio de trabajo administrado."
  type        = string
  default     = "10.4"
}
