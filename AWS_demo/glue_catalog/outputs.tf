output "customer_db_name" {
  description = "ARN of the newly created IAM role"
  value       = aws_glue_catalog_database.cust_glue_db.name
}
