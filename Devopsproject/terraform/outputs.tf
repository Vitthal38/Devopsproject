# Outputs

output "instance_id" {
  description = "ID of the EC2 instance"
  value       = aws_instance.main.id
}

output "instance_public_ip" {
  description = "Public IP address of the EC2 instance"
  value       = aws_instance.main.public_ip
}

output "instance_private_ip" {
  description = "Private IP address of the EC2 instance"
  value       = aws_instance.main.private_ip
}

output "instance_type" {
  description = "Instance type"
  value       = aws_instance.main.instance_type
}

output "root_volume_size" {
  description = "Root volume size in GB"
  value       = aws_instance.main.root_block_device[0].volume_size
}

output "security_group_id" {
  description = "Security Group ID"
  value       = aws_security_group.main.id
}
