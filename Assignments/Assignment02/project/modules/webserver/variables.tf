variable "env_prefix" {
  description = "Environment prefix for resource naming."
  type        = string
}

variable "instance_name" {
  description = "Name of the EC2 instance."
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type."
  type        = string
}

variable "ami_id" {
  description = "AMI ID used to launch the EC2 instance."
  type        = string
}

variable "availability_zone" {
  description = "Availability Zone for the EC2 instance."
  type        = string
}

variable "subnet_id" {
  description = "Subnet ID where the instance will be launched."
  type        = string
}

variable "security_group_id" {
  description = "Security group ID attached to the instance."
  type        = string
}

variable "public_key" {
  description = "Path to the SSH public key."
  type        = string
}

variable "script_path" {
  description = "Path to the User Data script."
  type        = string
}

variable "instance_suffix" {
  description = "Unique suffix for the instance resources."
  type        = string
}

variable "common_tags" {
  description = "Common tags applied to resources."
  type        = map(string)
}
