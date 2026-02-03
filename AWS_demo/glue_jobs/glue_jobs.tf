resource "aws_cloudwatch_log_group" "glue_job_logs" {
  name              = "/aws-glue/jobs/initialize-titanic-iceberg"
  retention_in_days = 7
}

resource "aws_cloudwatch_log_group" "glue_job_output_logs" {
  name              = "/aws-glue/jobs/output"
  retention_in_days = 7
}

# resource "aws_cloudwatch_log_group" "glue_job_error_logs" {
#   name              = "/aws-glue/jobs/error"
#   retention_in_days = 7
# }

resource "aws_glue_job" "initialize_iceberg" {
  name     = "initialize-titanic-iceberg"
  role_arn = var.glue_iam_role

  depends_on = [
    aws_cloudwatch_log_group.glue_job_logs,
    aws_cloudwatch_log_group.glue_job_output_logs,
    # aws_cloudwatch_log_group.glue_job_error_logs
  ]

  command {
    name            = "glueetl"
    script_location = "s3://${var.bucket_name}/scripts/initialize_iceberg_table.py"
    python_version  = "3"
  }

  default_arguments = {
    "--enable-glue-datacatalog"              = "true"
    "--datalake-formats"                     = "iceberg"
    "--database_name"                        = var.customer_database_name
    "--bucket_name"                          = var.bucket_name
    "--enable-continuous-cloudwatch-log"     = "true"
    "--enable-continuous-log-filter"         = "true"
    "--continuous-log-logGroup"              = aws_cloudwatch_log_group.glue_job_logs.name
    "--conf" = "spark.sql.extensions=org.apache.iceberg.spark.extensions.IcebergSparkSessionExtensions --conf spark.sql.catalog.glue_catalog=org.apache.iceberg.spark.SparkCatalog --conf spark.sql.catalog.glue_catalog.warehouse=s3://${var.bucket_name}/iceberg/ --conf spark.sql.catalog.glue_catalog.catalog-impl=org.apache.iceberg.aws.glue.GlueCatalog --conf spark.sql.catalog.glue_catalog.io-impl=org.apache.iceberg.aws.s3.S3FileIO"
  }

  glue_version = "4.0"
}

resource "aws_glue_job" "curation_iceberg_job" {
  name     = "curation-customer-iceberg"
  role_arn = var.glue_iam_role
  glue_version = "5.0"
  worker_type  = "G.1X"
  number_of_workers = 2


  depends_on = [
    aws_cloudwatch_log_group.glue_job_logs,
    aws_cloudwatch_log_group.glue_job_output_logs,
    # aws_cloudwatch_log_group.glue_job_error_logs
  ]

  command {
    name            = "glueetl"
    script_location = "s3://${var.bucket_name}/scripts/curation_iceberg_job.py"
    python_version  = "3"
  }

  default_arguments = {
    "--enable-glue-datacatalog"              = "true"
    "--datalake-formats"                     = "iceberg"
    "--database_name"                        = var.customer_database_name
    "--bucket_name"                          = var.bucket_name
    "--enable-continuous-cloudwatch-log"     = "true"
    "--enable-continuous-log-filter"         = "true"
    "--additional-python-modules"            = "pandas==1.5.3,openpyxl==3.1.2"
    "--continuous-log-logGroup"              = aws_cloudwatch_log_group.glue_job_logs.name
    "--conf" = "spark.sql.extensions=org.apache.iceberg.spark.extensions.IcebergSparkSessionExtensions --conf spark.sql.catalog.glue_catalog=org.apache.iceberg.spark.SparkCatalog --conf spark.sql.catalog.glue_catalog.warehouse=s3://${var.bucket_name}/iceberg/ --conf spark.sql.catalog.glue_catalog.catalog-impl=org.apache.iceberg.aws.glue.GlueCatalog --conf spark.sql.catalog.glue_catalog.io-impl=org.apache.iceberg.aws.s3.S3FileIO"
  }

  tags = {
    "ManagedBy" = "AWS"
  }
  dynamic "execution_property" {
    for_each = [1]
    content {
      max_concurrent_runs = 2
    }
  }
}

