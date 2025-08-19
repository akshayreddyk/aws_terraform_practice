terraform {
  required_version = ">= 1.5"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

# --- Provider (see table above for profile/region tweaks) ------------
provider "aws" {}

module "s3" {
  source = "./buckets"
}

module "iam" {
  source = "./iam"

  # Any of these are optional—override only what you need
  allowed_actions = ["s3:*"] # full control
  bucket_arns = [
    module.s3.bucket_arn,
    "${module.s3.bucket_arn}/*"
  ]
  bucket_name = module.s3.bucket_name
}

module "glue_catalog" {
  source = "./glue_catalog"
}

module "glue_crawler" {
  source = "./glue_crawler"
  iam_role_arn = module.iam.role_arn
  customer_database_name = module.glue_catalog.customer_db_name
  data_bucket_name = module.s3.bucket_name
}


#Create a new IAM role for the user, assume that role from local and then deploy the bucket policy
