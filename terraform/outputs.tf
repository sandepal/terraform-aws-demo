output "instance_id" {
  description = "EC2 instance ID."
  value       = aws_instance.web.id
}

output "public_ip" {
  description = "Auto-assigned public IP of the web server. Changes if the instance is stopped/started or replaced."
  value       = aws_instance.web.public_ip
}

output "public_dns" {
  description = "Public DNS name of the web server."
  value       = aws_instance.web.public_dns
}

output "security_group_id" {
  description = "ID of the web security group."
  value       = aws_security_group.web.id
}

output "ami_id" {
  description = "AMI ID used for the instance."
  value       = data.aws_ami.ubuntu.id
}
