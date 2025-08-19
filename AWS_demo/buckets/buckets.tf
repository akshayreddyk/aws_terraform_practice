# --- Resource: S3 bucket ---------------------------------------------
resource "aws_s3_bucket" "demo" {
  bucket        = "terraform-test-bucket-20250501" # must be globally unique
  force_destroy = true                             # allows terraform destroy even if objects exist

  tags = {
    Project = "TerraformGettingStarted"
    Owner   = "Data Head"
  }
}

# Optional: enable private ACL & block public access
resource "aws_s3_bucket_public_access_block" "demo" {
  bucket = aws_s3_bucket.demo.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

resource "aws_s3_bucket_policy" "demo_policy" {
  bucket = aws_s3_bucket.demo.id
  policy = templatefile(
    "${pathexpand("bucket_policies")}/terraform_bucket_policy.json",
    { bucket_arn = aws_s3_bucket.demo.arn }
  )
}