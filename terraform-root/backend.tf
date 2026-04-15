terraform {
  required_version = ">= 1.3.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }

  # Uncomment for remote state (recommended for teams)
   backend "s3" {
    bucket         = "rupali-anap-batch-31-terraform-bucket"
    key            = "infra/terraform.tfstate"
    region         = "ap-southeast-1"
  //  dynamodb_table = "terraform-lock"
   //encrypt        = true
  }
}
