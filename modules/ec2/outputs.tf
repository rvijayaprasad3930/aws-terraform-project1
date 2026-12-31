
output "web_server_public_ip" {
  description = "Public IP of the EC2 web server"
  value       = aws_instance.web_server.public_ip
}

output "web_server_instance_id" {
  description = "ID of the EC2 web server"
  value       = aws_instance.web_server.id
}
