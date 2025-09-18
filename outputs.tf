output "ecs_cluster_arn" {
  value       = aws_ecs_cluster.prefect_cluster.arn
  description = "ECS cluster ARN"
}

output "ecs_service_name" {
  value = aws_ecs_service.prefect_service.name
}

output "secrets_manager_secret_arn" {
  value = aws_secretsmanager_secret.prefect_api_key.arn
}
