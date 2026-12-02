# HCP Terraform, CLI/API-driven (triggered from GitHub Actions).
# The API token is supplied by the pipeline as TF_TOKEN_app_terraform_io (GitHub secret).
terraform {
  cloud {
    organization = "ibm-sandepal-org"

    workspaces {
      name = "aws-infrastructure-test"
    }
  }
}
