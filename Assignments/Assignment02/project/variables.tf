variable "aws_region" {
  description = "AWS region for the lab resources."
  type        = string
}

variable "availability_zone" {
  description = "Availability Zone for the public subnet."
  type        = string
}

variable "ami_id" {
  description = "Amazon Linux 2023 AMI ID."
  type        = string
}

variable "vpc_cidr_block" {
  description = "IPv4 CIDR block for the VPC."
  type        = string

  validation {
    condition     = can(cidrnetmask(var.vpc_cidr_block))
    error_message = "Enter a valid IPv4 CIDR block for the VPC."
  }
}

variable "subnet_cidr_block" {
  description = "IPv4 CIDR block for the public subnet."
  type        = string

  validation {
    condition     = can(cidrnetmask(var.subnet_cidr_block))
    error_message = "Enter a valid IPv4 CIDR block for the subnet."
  }
}

variable "env_prefix" {
  description = "Unique prefix for naming lab resources."
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type for the lab."
  type        = string
}

variable "public_key" {
  description = "Path to the SSH public key file."
  type        = string
}

variable "backend_servers" {
  description = "List of backend server names, suffixes and script paths."
  type = list(object({
    name        = string
    suffix      = string
    script_path = string
  }))

  validation {
    condition = (
      length(var.backend_servers) == 3 &&
      toset([for server in var.backend_servers : server.name]) ==
      toset(["web-1", "web-2", "web-3"])
    )
    error_message = "Provide exactly three distinct servers: web-1, web-2 and web-3."
  }
}
