resource "aws_ecs_cluster" "prefect_cluster" {
  name = "prefect-cluster"
  setting {
    name  = "containerInsights"
    value = "enabled"
  }
  tags = { Name = var.name_tag }
}

resource "aws_service_discovery_private_dns_namespace" "prefect_ns" {
  name = "default.prefect.local"
  vpc  = aws_vpc.prefect_vpc.id
  tags = { Name = "${var.name_tag}-sdns" }
}

resource "aws_service_discovery_service" "sd_service" {
  name = "dev-worker"
  dns_config {
    namespace_id = aws_service_discovery_private_dns_namespace.prefect_ns.id
    dns_records {
      type = "A"
      ttl  = 10
    }
    routing_policy = "MULTIVALUE"
  }

  tags = { Name = "${var.name_tag}-cloudmap" }
}

resource "aws_security_group" "ecs_tasks_sg" {
  name        = "${var.name_tag}-tasks-sg"
  description = "Allow outbound to internet"
  vpc_id      = aws_vpc.prefect_vpc.id

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = { Name = "${var.name_tag}-tasks-sg" }
}

resource "aws_ecs_task_definition" "prefect_task" {
  family                   = "dev-worker"
  network_mode             = "awsvpc"
  requires_compatibilities = ["FARGATE"]
  cpu                      = "512"
  memory                   = "1024"
  execution_role_arn       = aws_iam_role.task_execution_role.arn

  container_definitions = jsonencode([
    {
      name      = "prefect-worker"
      image     = "prefecthq/prefect:2-latest"
      essential = true


      command = ["prefect", "agent", "start", "ecs"]
      environment = [
        { name = "PREFECT_ACCOUNT_ID", value = var.prefect_account_id },
        { name = "PREFECT_WORKSPACE_ID", value = var.prefect_workspace_id },
        { name = "PREFECT_ACCOUNT_URL", value = var.prefect_account_url }
      ]
      secrets = [
        {
          name      = "PREFECT_API_KEY"
          valueFrom = aws_secretsmanager_secret.prefect_api_key.arn
        }
      ]
      logConfiguration = {
        logDriver = "awslogs"
        options = {
          "awslogs-group"         = "/ecs/dev-worker"
          "awslogs-region"        = var.aws_region
          "awslogs-stream-prefix" = "ecs"
        }
      }
    }
  ])
}

resource "aws_ecs_service" "prefect_service" {
  name            = "dev-worker"
  cluster         = aws_ecs_cluster.prefect_cluster.id
  task_definition = aws_ecs_task_definition.prefect_task.arn
  desired_count   = 1
  launch_type     = "FARGATE"

  network_configuration {
    subnets          = aws_subnet.private[*].id
    security_groups  = [aws_security_group.ecs_tasks_sg.id]
    assign_public_ip = false
  }

  service_registries {
    registry_arn = aws_service_discovery_service.sd_service.arn
  }

  depends_on = [aws_service_discovery_service.sd_service]
}
