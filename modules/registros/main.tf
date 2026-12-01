locals {
  business_filters = {
    for key, filter in {
      occupancy = {
        service     = "contracts"
        pattern     = "{ $.eventType = \"lease.created\" }"
        metric_name = "OccupancyLeaseCreated"
      }
      delinquency = {
        service     = "payments"
        pattern     = "{ $.eventType = \"invoice.overdue\" }"
        metric_name = "DelinquencyInvoiceOverdue"
      }
      maintenance = {
        service     = "maintenance"
        pattern     = "{ $.eventType = \"maintenance.closed\" }"
        metric_name = "MaintenanceTicketClosed"
      }
    } : key => filter
    if contains(var.ecs_services, filter.service)
  }
}

resource "aws_cloudwatch_log_group" "ecs" {
  for_each = toset(var.ecs_services)

  name              = "/ecs/${var.project_name}-${var.environment}/${each.key}"
  retention_in_days = var.log_retention_in_days

  tags = {
    Service = each.key
    Tier    = "ecs"
  }
}

resource "aws_cloudwatch_log_group" "lambda" {
  for_each = toset(var.lambda_functions)

  name              = "/aws/lambda/${each.key}"
  retention_in_days = var.log_retention_in_days

  tags = {
    Function = each.key
    Tier     = "lambda"
  }
}

resource "aws_cloudwatch_log_metric_filter" "ecs_errors" {
  for_each = toset(var.ecs_services)

  name           = "${var.project_name}-${var.environment}-${each.key}-errors"
  pattern        = "{ $.level = \"ERROR\" }"
  log_group_name = aws_cloudwatch_log_group.ecs[each.key].name

  metric_transformation {
    name          = "ServiceErrors-${each.key}"
    namespace     = "${var.metrics_namespace}/Services"
    value         = "1"
    default_value = "0"
  }
}

resource "aws_cloudwatch_log_metric_filter" "lambda_errors" {
  for_each = toset(var.lambda_functions)

  name           = "${var.project_name}-${var.environment}-${each.key}-errors"
  pattern        = "?ERROR ?Exception ?Traceback"
  log_group_name = aws_cloudwatch_log_group.lambda[each.key].name

  metric_transformation {
    name          = "LambdaLogErrors-${each.key}"
    namespace     = "${var.metrics_namespace}/Lambdas"
    value         = "1"
    default_value = "0"
  }
}

resource "aws_cloudwatch_log_metric_filter" "business_events" {
  for_each = local.business_filters

  name           = "${var.project_name}-${var.environment}-${each.key}-events"
  pattern        = each.value.pattern
  log_group_name = aws_cloudwatch_log_group.ecs[each.value.service].name

  metric_transformation {
    name          = each.value.metric_name
    namespace     = "${var.metrics_namespace}/Business"
    value         = "1"
    default_value = "0"
  }
}
