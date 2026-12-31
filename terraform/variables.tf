variable "aws_region" {
  description = "AWS region where everything is created"
  type        = string
  default     = "ap-south-1"
}

variable "project_name" {
  description = "Prefix used in resource names"
  type        = string
  default     = "travelmemory"
}

variable "vpc_cidr" {
  description = "IP range of the VPC"
  type        = string
  default     = "10.0.0.0/16"
}

variable "public_subnet_cidr" {
  description = "IP range of the public subnet (web server)"
  type        = string
  default     = "10.0.1.0/24"
}

variable "private_subnet_cidr" {
  description = "IP range of the private subnet (database server)"
  type        = string
  default     = "10.0.2.0/24"
}

variable "instance_type" {
  description = "EC2 instance type for both servers"
  type        = string
  default     = "t3.micro"
}

variable "my_ip" {
  description = "My public IP with /32, the only address allowed to SSH to the web server"
  type        = string

  validation {
    condition     = can(cidrhost(var.my_ip, 0)) && endswith(var.my_ip, "/32")
    error_message = "Give a single IPv4 address with /32, for example 203.0.113.10/32."
  }
}

variable "private_key_path" {
  description = "Path of the SSH private key. The public key must be next to it with .pub at the end."
  type        = string
  default     = "~/.ssh/travelmemory-key"
}
