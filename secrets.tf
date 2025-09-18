# Normally, we would store the Prefect API key in AWS Secrets Manager
# so the ECS task can fetch it securely.
# Since custom work pools are not available in my Prefect tier,
# the ECS worker is not deployed, and thus this secret is unused.

resource "aws_secretsmanager_secret" "prefect_api_key" {
  name        = "prefect-api-key"
  description = "Prefect Cloud API Key"
}

resource "aws_secretsmanager_secret_version" "prefect_api_key_version" {
  secret_id     = aws_secretsmanager_secret.prefect_api_key.id
  secret_string = var.prefect_api_key
}
