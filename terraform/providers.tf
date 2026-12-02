# Authentication is provided by HCP Terraform dynamic credentials
# (workspace env vars TFC_AWS_PROVIDER_AUTH / TFC_AWS_RUN_ROLE_ARN).
# No credentials are configured in code.
provider "aws" {
  region = var.aws_region

  default_tags {
    tags = local.tags
  }
}

locals {
  name_prefix = "${var.project_name}-${var.environment}"

  tags = {
    Project     = var.project_name
    Environment = var.environment
    Owner       = var.owner
    ManagedBy   = "terraform"
  }
}
