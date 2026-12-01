provider "aws" {
  region = var.aws_region

  default_tags {
    tags = {
      Project     = var.project_name
      Environment = var.environment
      ManagedBy   = "terraform"
      Repository  = "techo-monitoring"
    }
  }
}

locals {
  metrics_namespace = "Techo/${var.environment}"
}

module "registros" {
  source = "./modules/registros"

  project_name          = var.project_name
  environment           = var.environment
  ecs_services          = var.ecs_services
  lambda_functions      = var.lambda_functions
  log_retention_in_days = var.log_retention_in_days
  metrics_namespace     = local.metrics_namespace
}

module "alarmas" {
  source = "./modules/alarmas"

  project_name                      = var.project_name
  environment                       = var.environment
  ecs_cluster_name                  = var.ecs_cluster_name
  ecs_services                      = var.ecs_services
  lambda_functions                  = var.lambda_functions
  dlq_names                         = var.dlq_names
  alb_arn_suffix                    = var.alb_arn_suffix
  rds_instance_identifier           = var.rds_instance_identifier
  alert_emails                      = var.alert_emails
  alb_5xx_threshold                 = var.alb_5xx_threshold
  alb_latency_p95_seconds_threshold = var.alb_latency_p95_seconds_threshold
  ecs_cpu_threshold                 = var.ecs_cpu_threshold
  ecs_memory_threshold              = var.ecs_memory_threshold
  rds_cpu_threshold                 = var.rds_cpu_threshold
  rds_free_storage_bytes_threshold  = var.rds_free_storage_bytes_threshold
  rds_connections_threshold         = var.rds_connections_threshold
  alarm_evaluation_periods          = var.alarm_evaluation_periods
}

module "tableros" {
  source = "./modules/tableros"

  project_name                     = var.project_name
  environment                      = var.environment
  aws_region                       = var.aws_region
  ecs_cluster_name                 = var.ecs_cluster_name
  ecs_services                     = var.ecs_services
  lambda_functions                 = var.lambda_functions
  dlq_names                        = var.dlq_names
  alb_arn_suffix                   = var.alb_arn_suffix
  rds_instance_identifier          = var.rds_instance_identifier
  metrics_namespace                = local.metrics_namespace
  grafana_authentication_providers = var.grafana_authentication_providers
  grafana_version                  = var.grafana_version
}
