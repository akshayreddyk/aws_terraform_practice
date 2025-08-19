########################################
# Generic, re-usable inputs
########################################
variable "customer_database_name" {
  description = "Glue catalog databases"
  type        = string
  default     = "customer_database"
}

variable "iam_role_arn" {
  description = "IAM Role ARN"
  type        = string
}

variable "data_bucket_name" {
  description = "bucket_name"
  type = string
}
