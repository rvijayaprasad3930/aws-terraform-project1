
variable "project_name" {
  description = "Name of the project"
  type        = string
}

variable "vpc_cidr" {
  description = "CIDR block for the VPC"
  type        = string
}

variable "environment" {
  description = "Environment name"
  type        = string
}
variable "resource_prefix" {
  description = "Resource naming prefix"
  type        = string
}

variable "ingress_rules" {
  description = "Security group ingress rules"

  type = list(object({
    description                          = string
    from_port                            = number
    to_port                              = number
    protocol                             = string
    cidr_blocks                          = optional(list(string), [])
    prefix_list_ids                      = optional(list(string), [])
    use_ec2_instance_connect_prefix_list = optional(bool, false)
  }))

  default = [
    {
      description = "HTTP access"
      from_port   = 80
      to_port     = 80
      protocol    = "tcp"
      cidr_blocks = ["0.0.0.0/0"]
    },
    {
      description                          = "SSH access from EC2 Instance Connect"
      from_port                            = 22
      to_port                              = 22
      protocol                             = "tcp"
      use_ec2_instance_connect_prefix_list = true
    }
  ]
}

