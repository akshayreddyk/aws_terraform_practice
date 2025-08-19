########################################
# Generic, re-usable inputs
########################################
variable "admin_role" {
  description = "Admin Role"
  type        = string
  default     = "S3TerraformRole"
}

variable "bucket_name" {
  type        = string
  description = "Name of the S3 bucket to grant access to"
}


variable "allowed_actions" {
  description = <<EOT
List of S3 actions the role may perform.
Typical sets:
  ["s3:*"]                                # full control
  ["s3:ListBucket", "s3:GetObject"]       # read-only
  ["s3:ListBucket", "s3:GetObject",
   "s3:PutObject", "s3:DeleteObject"]     # read/write
EOT
  type        = list(string)
  default     = [
    "s3:ListBucket",
    "s3:GetObject",
    "s3:PutObject",
    "s3:DeleteObject"
  ]
}

variable "bucket_arns" {
  description = <<EOT
ARNs of the buckets (and objects) this role can touch.
Use ["arn:aws:s3:::*"] for every bucket, or a list
like ["arn:aws:s3:::my-bucket", "arn:aws:s3:::my-bucket/*"].
EOT
  type        = list(string)
  default     = ["arn:aws:s3:::*", "arn:aws:s3:::*/*"]
}

variable "trusted_principals" {
  description = <<EOT
AWS principals allowed to assume this role.
Give full ARNs of users, roles, or accounts.  By default the
root of *your* account can assume it; add more as needed.
EOT
  type        = list(string)
  default     = []
}
