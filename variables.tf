variable "aws_region" {
  type    = string
  default = "us-east-1"
}

variable "prefect_secret_name" {
  type    = string
  default = "prefect_api_key"
}

variable "vpc_cidr" {
  type    = string
  default = "10.0.0.0/16"
}

variable "name_tag" {
  type    = string
  default = "prefect-ecs"
}

variable "prefect_account_id" {
  type    = string
  default = ""
}

variable "prefect_workspace_id" {
  type    = string
  default = ""
}

variable "prefect_account_url" {
  type    = string
  default = "https://api.prefect.io"
}

variable "prefect_api_key_value" {
  type        = string
  description = "not storing here for security"
  default     = ""
}

variable "prefect_api_key" {
  description = "Your Prefect Cloud API Key"
  type        = string
}
