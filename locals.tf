locals {
  deployment_name = "${var.project_name}-${var.environment}"

  resource_prefix = var.environment == "dev" ? "devops" : local.deployment_name

  ec2_name = var.environment == "dev" ? "devops-web-server" : "devops-${var.environment}-web-server"
}
