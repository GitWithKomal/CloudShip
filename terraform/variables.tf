variable "aws_region" {
  description = "AWS region for CloudShip deployment"
  type        = string
  default     = "ap-south-1"
}

variable "project_name" {
  description = "Name used to identify CloudShip resources"
  type        = string
  default     = "cloudship"
}

variable "container_port" {
  description = "Port exposed by the application container"
  type        = number
  default     = 8000
}

variable "cpu" {
  description = "Fargate task CPU units"
  type        = number
  default     = 256
}

variable "memory" {
  description = "Fargate task memory in MiB"
  type        = number
  default     = 512
}

variable "allowed_cidr" {
  description = "CIDR range allowed to access the CloudShip API"
  type        = string
  default     = "47.11.20.66/32"
}

variable "desired_count" {
  description = "Number of ECS tasks to run"
  type        = number
  default     = 0
}
