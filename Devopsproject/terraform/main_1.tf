# Provider Configuration
provider "aws" {
  region = var.aws_region
}

# EC2 Instance
resource "aws_instance" "main" {
  ami           = var.ami_id
  instance_type = "c7i-flex.large"

  # Root EBS Volume - 20 GB
  root_block_device {
    volume_size           = 20
    volume_type           = "gp3"
    delete_on_termination = true
    encrypted             = true

    tags = {
      Name = "${var.instance_name}-root-volume"
    }
  }

  # Security Group
  vpc_security_group_ids = [aws_security_group.main.id]

  # Key Pair for SSH access
  key_name = "linuxkp"

  # Enable detailed monitoring
  monitoring = true

  tags = {
    Name        = var.instance_name
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
}

# Security Group
resource "aws_security_group" "main" {
  name        = "LinuxSG1"
  description = "Security group for ${var.instance_name}"

  # SSH Access
  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"] # Restrict this to your IP in production
    description = "SSH access"
  }

  # Allow all outbound traffic
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
    description = "Allow all outbound traffic"
  }

  tags = {
    Name      = "${var.instance_name}-sg"
    ManagedBy = "Terraform"
  }
}
