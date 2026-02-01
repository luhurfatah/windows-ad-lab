variable "aws_region" {
  description = "AWS Region"
  default     = "us-east-1"
}

variable "project_name" {
  description = "Project Name for tagging"
  default     = "AD-Lab"
}

variable "vpc_cidr" {
  description = "CIDR for VPC"
  default     = "10.0.0.0/16"
}

variable "public_subnet_cidr" {
  description = "CIDR for Public Subnet"
  default     = "10.0.1.0/24"
}

variable "allowed_ip" {
  description = "IP address allowed to RDP (default 0.0.0.0/0 for lab, but safer to restrict)"
  default     = "0.0.0.0/0"
}

variable "instance_type" {
  description = "Instance type for DC (t3.medium recommended for Windows Server)"
  default     = "t3.medium"
}
