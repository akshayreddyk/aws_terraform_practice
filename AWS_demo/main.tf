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
  source      = "./glue_catalog"
  bucket_name = module.s3.bucket_name
  glue_iam_role = module.iam.role_arn
}

module "glue_jobs" {
  source          = "./glue_jobs"
  glue_iam_role   = module.iam.role_arn
  bucket_name     = module.s3.bucket_name
  customer_database_name = module.glue_catalog.customer_db_name
}

module "glue_crawler" {
  source                 = "./glue_crawler"
  iam_role_arn           = module.iam.role_arn
  customer_database_name = module.glue_catalog.customer_db_name
  data_bucket_name       = module.s3.bucket_name
}

resource "aws_s3_object" "upload_scripts" {
  for_each = fileset("${path.module}/scripts/", "*")
  bucket = module.s3.bucket_name
  key    = "scripts/${each.value}"
  source = "${path.module}/scripts/${each.value}"
  source_hash = filemd5("${path.module}/scripts/${each.value}")
}


#Create a new IAM role for the user, assume that role from local and then deploy the bucket policy
