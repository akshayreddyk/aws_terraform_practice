########################################
# Generic, re-usable inputs
########################################
variable "customer_database_name" {
  description = "List of glue catalog databases"
  type        = string
  default     = "customer_database"
}

variable "test_database_name" {
  description = "List of glue catalog databases"
  type        = string
  default     = "test_database"
}

variable "bucket_name" {
  description = "S3 bucket name"
  type = string
  default = ""
}

variable "glue_iam_role" {
  description = "IAM role for glue service"
  type = string
  default = ""
}
