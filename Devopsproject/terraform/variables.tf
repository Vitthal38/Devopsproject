# Variables

variable "aws_region" {
  description = "AWS region to deploy the instance"
  type        = string
  default     = "ap-south-1"
}

variable "ami_id" {
  description = "AMI ID for the EC2 instance (Amazon Linux 2023 us-east-1)"
  type        = string
  default     = "ami-07216ac99dc46a187" # Amazon Linux 2023 - update as needed
}

variable "instance_name" {
  description = "Name tag for the EC2 instance"
  type        = string
  default     = "my-c7flex-instance"
}

variable "environment" {
  description = "Environment name (dev, staging, prod)"
  type        = string
  default     = "dev"
}

variable "key_name" {
  description = "Name of the existing AWS Key Pair for SSH access"
  type        = string
  default     = ""  # Set your key pair name here
}
