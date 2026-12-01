data "aws_iam_policy_document" "grafana_assume_role" {
  statement {
    effect  = "Allow"
    actions = ["sts:AssumeRole"]

    principals {
      type        = "Service"
      identifiers = ["grafana.amazonaws.com"]
    }
  }
}

resource "aws_iam_role" "grafana_cloudwatch" {
  name               = "${var.project_name}-${var.environment}-grafana-cloudwatch"
  assume_role_policy = data.aws_iam_policy_document.grafana_assume_role.json
}

data "aws_iam_policy_document" "grafana_cloudwatch_readonly" {
  statement {
    sid    = "CloudWatchMetricsReadOnly"
    effect = "Allow"
    actions = [
      "cloudwatch:DescribeAlarmsForMetric",
      "cloudwatch:DescribeAlarmHistory",
      "cloudwatch:DescribeAlarms",
      "cloudwatch:ListMetrics",
      "cloudwatch:GetMetricData",
      "cloudwatch:GetInsightRuleReport",
    ]
    resources = ["*"]
  }

  statement {
    sid    = "CloudWatchLogsReadOnly"
    effect = "Allow"
    actions = [
      "logs:DescribeLogGroups",
      "logs:GetLogGroupFields",
      "logs:StartQuery",
      "logs:StopQuery",
      "logs:GetQueryResults",
      "logs:GetLogEvents",
    ]
    resources = ["*"]
  }

  statement {
    sid    = "CloudWatchDiscoveryReadOnly"
    effect = "Allow"
    actions = [
      "ec2:DescribeTags",
      "ec2:DescribeInstances",
      "ec2:DescribeRegions",
      "tag:GetResources",
    ]
    resources = ["*"]
  }
}

resource "aws_iam_role_policy" "grafana_cloudwatch_readonly" {
  name   = "${var.project_name}-${var.environment}-grafana-cloudwatch-readonly"
  role   = aws_iam_role.grafana_cloudwatch.id
  policy = data.aws_iam_policy_document.grafana_cloudwatch_readonly.json
}

resource "aws_grafana_workspace" "main" {
  name                     = "${var.project_name}-${var.environment}-grafana"
  description              = "Espacio de trabajo de observabilidad de Techo (${var.environment})."
  account_access_type      = "CURRENT_ACCOUNT"
  authentication_providers = var.grafana_authentication_providers
  permission_type          = "SERVICE_MANAGED"
  data_sources             = ["CLOUDWATCH"]
  role_arn                 = aws_iam_role.grafana_cloudwatch.arn
  grafana_version          = var.grafana_version
}

locals {
  ecs_cpu_metrics = [
    for service in var.ecs_services : [
      "AWS/ECS",
      "CPUUtilization",
      "ClusterName",
      var.ecs_cluster_name,
      "ServiceName",
      "${var.project_name}-${var.environment}-${service}",
    ]
  ]

  ecs_memory_metrics = [
    for service in var.ecs_services : [
      "AWS/ECS",
      "MemoryUtilization",
      "ClusterName",
      var.ecs_cluster_name,
      "ServiceName",
      "${var.project_name}-${var.environment}-${service}",
    ]
  ]

  dlq_metrics = [
    for queue in var.dlq_names : [
      "AWS/SQS",
      "ApproximateNumberOfMessagesVisible",
      "QueueName",
      queue,
    ]
  ]

  lambda_error_metrics = [
    for fn in var.lambda_functions : [
      "AWS/Lambda",
      "Errors",
      "FunctionName",
      fn,
    ]
  ]

  dashboard_widgets = [
    {
      type   = "metric"
      x      = 0
      y      = 0
      width  = 8
      height = 6
      properties = {
        title  = "Ocupación de inmuebles"
        region = var.aws_region
        view   = "timeSeries"
        stat   = "Average"
        period = 300
        metrics = [
          ["${var.metrics_namespace}/Business", "OccupancyRatePercent"],
          ["${var.metrics_namespace}/Business", "OccupancyLeaseCreated", { stat = "Sum" }],
        ]
      }
    },
    {
      type   = "metric"
      x      = 8
      y      = 0
      width  = 8
      height = 6
      properties = {
        title  = "Mora y facturas vencidas"
        region = var.aws_region
        view   = "timeSeries"
        stat   = "Average"
        period = 300
        metrics = [
          ["${var.metrics_namespace}/Business", "DelinquencyRatePercent"],
          ["${var.metrics_namespace}/Business", "DelinquencyInvoiceOverdue", { stat = "Sum" }],
        ]
      }
    },
    {
      type   = "metric"
      x      = 16
      y      = 0
      width  = 8
      height = 6
      properties = {
        title  = "Tiempos de mantenimiento"
        region = var.aws_region
        view   = "timeSeries"
        stat   = "Average"
        period = 300
        metrics = [
          ["${var.metrics_namespace}/Business", "MaintenanceResolutionHours"],
          ["${var.metrics_namespace}/Business", "MaintenanceTicketClosed", { stat = "Sum" }],
        ]
      }
    },
    {
      type   = "metric"
      x      = 0
      y      = 6
      width  = 12
      height = 6
      properties = {
        title  = "Salud del ALB: errores 5xx y latencia p95"
        region = var.aws_region
        view   = "timeSeries"
        period = 60
        metrics = [
          ["AWS/ApplicationELB", "HTTPCode_ELB_5XX_Count", "LoadBalancer", var.alb_arn_suffix, { stat = "Sum" }],
          ["AWS/ApplicationELB", "HTTPCode_Target_5XX_Count", "LoadBalancer", var.alb_arn_suffix, { stat = "Sum" }],
          ["AWS/ApplicationELB", "TargetResponseTime", "LoadBalancer", var.alb_arn_suffix, { stat = "p95", yAxis = "right" }],
        ]
      }
    },
    {
      type   = "metric"
      x      = 12
      y      = 6
      width  = 12
      height = 6
      properties = {
        title  = "Salud de RDS PostgreSQL"
        region = var.aws_region
        view   = "timeSeries"
        period = 60
        metrics = [
          ["AWS/RDS", "CPUUtilization", "DBInstanceIdentifier", var.rds_instance_identifier, { stat = "Average" }],
          ["AWS/RDS", "DatabaseConnections", "DBInstanceIdentifier", var.rds_instance_identifier, { stat = "Average", yAxis = "right" }],
        ]
      }
    },
    {
      type   = "metric"
      x      = 0
      y      = 12
      width  = 12
      height = 6
      properties = {
        title   = "Salud de servicios ECS: CPU"
        region  = var.aws_region
        view    = "timeSeries"
        stat    = "Average"
        period  = 60
        metrics = local.ecs_cpu_metrics
      }
    },
    {
      type   = "metric"
      x      = 12
      y      = 12
      width  = 12
      height = 6
      properties = {
        title   = "Salud de servicios ECS: memoria"
        region  = var.aws_region
        view    = "timeSeries"
        stat    = "Average"
        period  = 60
        metrics = local.ecs_memory_metrics
      }
    },
    {
      type   = "metric"
      x      = 0
      y      = 18
      width  = 12
      height = 6
      properties = {
        title   = "Colas de mensajes muertos SQS"
        region  = var.aws_region
        view    = "timeSeries"
        stat    = "Maximum"
        period  = 60
        metrics = local.dlq_metrics
      }
    },
    {
      type   = "metric"
      x      = 12
      y      = 18
      width  = 12
      height = 6
      properties = {
        title   = "Errores en funciones Lambda"
        region  = var.aws_region
        view    = "timeSeries"
        stat    = "Sum"
        period  = 60
        metrics = local.lambda_error_metrics
      }
    },
  ]
}

resource "aws_cloudwatch_dashboard" "platform_health" {
  dashboard_name = "${var.project_name}-${var.environment}-platform-health"
  dashboard_body = jsonencode({
    widgets = local.dashboard_widgets
  })
}
