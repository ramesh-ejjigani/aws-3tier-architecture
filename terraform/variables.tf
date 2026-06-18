variable "aws_region" {
  description = "AWS Region"
  default     = "ap-south-1"
}

variable "project_name" {
  description = "Project name prefix"
  default     = "ramesh"
}

variable "vpc_cidr" {
  description = "VPC CIDR block"
  default     = "10.0.0.0/16"
}

variable "public_subnet_1a_cidr" {
  default = "10.0.1.0/24"
}

variable "public_subnet_1b_cidr" {
  default = "10.0.2.0/24"
}

variable "private_app_subnet_1a_cidr" {
  default = "10.0.3.0/24"
}

variable "private_app_subnet_1b_cidr" {
  default = "10.0.4.0/24"
}

variable "private_db_subnet_1a_cidr" {
  default = "10.0.5.0/24"
}

variable "private_db_subnet_1b_cidr" {
  default = "10.0.6.0/24"
}

variable "instance_type" {
  description = "EC2 instance type"
  default     = "t2.micro"
}

variable "key_pair_name" {
  description = "EC2 key pair name"
  default     = "ramesh-key-pair"
}

variable "db_username" {
  description = "RDS master username"
  default     = "admin"
}

variable "db_password" {
  description = "RDS master password"
  default     = "Ramesh@123"
  sensitive   = true
}

variable "db_name" {
  description = "Initial database name"
  default     = "rameshdb"
}

variable "domain_name" {
  description = "Domain name"
  default     = "rameshcloud.online"
}

variable "ami_id" {
  description = "Amazon Linux 2023 AMI for ap-south-1"
  default     = "ami-0f58b397bc5c1f2e8"
}
