variable "aws_region" {
  description = "AWS Region"
  type        = string
  default     = "ap-south-1"
}

variable "vpc_cidr" { default = "10.0.0.0/16" }
variable "public_subnets" {
  type    = list(string)
  default = ["10.0.1.0/24", "10.0.2.0/24"]
}

variable "private_subnets" {
  type    = list(string)
  default = ["10.0.11.0/24", "10.0.12.0/24"]
}

variable "instance_type" { default = "t3.micro" }
variable "asg_desired_capacity" { default = 1 }
variable "asg_min_size" { default = 1 }
variable "asg_max_size" { default = 2 }

variable "db_username" { default = "admin" }
variable "db_allocated_storage" { default = 20 }
variable "db_engine" { default = "mysql" }
variable "db_engine_version" { default = "8.0" }

variable "secret_rotation_days" {
  description = "Secrets Manager rotation schedule in days"
  type        = number
  default     = 7
}

variable "alb_certificate_arn" {
  description = "(Optional) ACM certificate ARN for HTTPS listener. If empty, only HTTP listener is created"
  type        = string
  default     = ""
}
