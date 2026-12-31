
variable "instance_type" {
  description = "EC2 instance type"
  type        = string
}

variable "public_subnet_id" {
  description = "Public subnet ID"
  type        = string
}

variable "web_security_group_id" {
  description = "Web security group ID"
  type        = string
}
variable "environment" {
  description = "Environment name"
  type        = string
}
variable "ec2_name" {
  description = "EC2 instance name"
  type        = string
}
