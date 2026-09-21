output "instance_id" {
  description = "ID of the production EC2 instance"
  value       = module.ec2.instance_id
}

output "public_ip" {
  description = "Public IP of the production EC2 instance"
  value       = module.ec2.public_ip
}

output "private_ip" {
  description = "Private IP of the production EC2 instance"
  value       = module.ec2.private_ip
}

output "public_dns" {
  description = "Public DNS of the production EC2 instance"
  value       = module.ec2.public_dns
}