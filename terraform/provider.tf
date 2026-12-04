provider "aws" {
  region = var.aws_region
  default_tags {
    tags = {
      Project     = "aws-cloud-infrastructure-cicd"
      Environment = var.environment
      ManagedBy   = "Terraform"
    }
  }
}
