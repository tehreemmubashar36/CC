variable "vpc_id" {
  description = "ID of the VPC for the security groups."
  type        = string
}

variable "env_prefix" {
  description = "Unique prefix for naming security groups."
  type        = string
}

variable "my_ip" {
  description = "Public IPv4 address for SSH access."
  type        = string
}

