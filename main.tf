
# VPC Module
module "vpc" {
  source = "./modules/vpc"

  project_name    = var.project_name
  vpc_cidr        = var.vpc_cidr
  environment     = var.environment
  resource_prefix = local.resource_prefix
}

# EC2 Module
module "ec2" {
  source = "./modules/ec2"

  instance_type         = "t3.micro"
  public_subnet_id      = module.vpc.public_subnet_id
  web_security_group_id = module.vpc.web_security_group_id
  environment           = var.environment
  ec2_name              = local.ec2_name
}

# Preserve existing VPC resource addresses
moved {
  from = aws_vpc.main
  to   = module.vpc.aws_vpc.main
}

moved {
  from = aws_subnet.public
  to   = module.vpc.aws_subnet.public
}

moved {
  from = aws_subnet.private
  to   = module.vpc.aws_subnet.private
}

moved {
  from = aws_internet_gateway.igw
  to   = module.vpc.aws_internet_gateway.igw
}

moved {
  from = aws_route_table.public
  to   = module.vpc.aws_route_table.public
}

moved {
  from = aws_route_table.private
  to   = module.vpc.aws_route_table.private
}

moved {
  from = aws_route_table_association.public_association
  to   = module.vpc.aws_route_table_association.public_association
}

moved {
  from = aws_route_table_association.private_association
  to   = module.vpc.aws_route_table_association.private_association
}

moved {
  from = aws_security_group.web_sg
  to   = module.vpc.aws_security_group.web_sg
}

moved {
  from = aws_instance.web_server
  to   = module.ec2.aws_instance.web_server
}
