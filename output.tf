output "vpc_cidr" {
  description = "CIDR block of the VPC"
  value       = var.vpc_cidr
}

output "vpc_id" {
  description = "ID of the VPC"
  value       = module.vpc.vpc_id
}

output "web_server_public_ip" {
  description = "Public IP of the EC2 web server"
  value       = module.ec2.web_server_public_ip
}
output "deployment_name" {
  description = "Name of the current deployment"
  value       = local.deployment_name
}


