resource "aws_glue_classifier" "s3_csv_classifier" {
  name = "s3_csv_classifier"
  csv_classifier {
    allow_single_column    = false
    contains_header        = "PRESENT"
    delimiter              = ","
    quote_symbol           = "\""
    disable_value_trimming = false
    serde                  = "OpenCSVSerDe"
  }
}

resource "aws_glue_crawler" "demo_s3_crawler" {
  database_name = var.customer_database_name
  name          = "demo_s3_crawler"
  role          = var.iam_role_arn
  s3_target {
    path = "s3://${var.data_bucket_name}/customer_data/"
  }
  classifiers = [aws_glue_classifier.s3_csv_classifier.name]
  recrawl_policy {
    recrawl_behavior = "CRAWL_EVERYTHING"
  }
  schema_change_policy {
    update_behavior = "UPDATE_IN_DATABASE"
    delete_behavior = "DELETE_FROM_DATABASE"
  }
  lineage_configuration {
    crawler_lineage_settings = "ENABLE"
  }
  configuration = "{\"Version\":1.0, \"CrawlerOutput\":{\"Partitions\":{\"AddOrUpdateBehavior\":\"InheritFromTable\"}, \"Tables\":{\"AddOrUpdateBehavior\":\"MergeNewColumns\"}}}"
}