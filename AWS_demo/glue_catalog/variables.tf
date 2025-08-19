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
