# techo-monitoring

Definición de observabilidad en AWS para la plataforma Techo mediante Terraform `1.17.2` y el proveedor `hashicorp/aws` `6.74.0`.

> Nota: este repositorio no se aplica contra AWS ni usa credenciales reales. Toda verificación es estática (`fmt`, `init -backend=false` y `validate`).

## Qué incluye

- `modules/registros`: grupos de registros en CloudWatch Logs para los servicios ECS y las funciones Lambda (`techo-reminders` y `techo-receipts`), con retención por ambiente y filtros de métricas para errores y eventos de negocio.
- `modules/alarmas`: tema SNS de alertas y alarmas CloudWatch para las tres colas DLQ de SQS, errores 5xx y latencia p95 del ALB, CPU y memoria de ECS, CPU, espacio libre y conexiones de RDS, y errores en las funciones Lambda.
- `modules/tableros`: espacio de trabajo de Amazon Managed Grafana con rol IAM de solo lectura hacia CloudWatch y tablero CloudWatch de salud de la plataforma (ocupación, mora, tiempos de mantenimiento y salud de servicios).
- `environments/`: archivos `dev.tfvars`, `staging.tfvars` y `prod.tfvars` con umbrales y retenciones por ambiente.

## Cómo se valida

Con Docker (sin instalar Terraform ni usar credenciales de AWS):

```bash
docker build --target test .
```

La etapa `test` ejecuta:

1. `terraform fmt -check -diff -recursive`
2. `terraform init -backend=false -input=false`
3. `terraform validate`

## Cómo se construye la imagen final

```bash
docker build -t techo/monitoring:dev .
```

## Licencia

Este repositorio se distribuye bajo la licencia GNU General Public License v2.0 (`GPL-2.0-only`). Consulta el archivo [LICENSE](LICENSE) para el texto completo.
