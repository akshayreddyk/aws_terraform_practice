resource "aws_glue_catalog_database" "cust_glue_db" {
  name = var.customer_database_name
  description = "glue catalog database"
}

resource "aws_glue_catalog_database" "test_glue_db" {
  name = var.test_database_name
  description = "glue catalog database"
}
