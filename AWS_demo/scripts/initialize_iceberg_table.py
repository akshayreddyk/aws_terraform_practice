import sys
from awsglue.context import GlueContext
from awsglue.utils import getResolvedOptions
from awsglue.job import Job
from pyspark.context import SparkContext
from pyspark.sql.types import *

from pyspark.sql.functions import days, months, years

if __name__ == "__main__":
    args = getResolvedOptions(sys.argv, ['JOB_NAME', 'database_name', 'bucket_name'])
    database_name = args['database_name']
    bucket_name = args['bucket_name']
    sc = SparkContext()
    glueContext = GlueContext(sc)
    spark = glueContext.spark_session
    partitions = [
        {"partition_logic": "years('event_ts')"},
        {"partition_logic": "months('event_ts')"},
        {"partition_logic": "days('event_ts')"}
    ]
    parts = [eval(p["partition_logic"]) for p in partitions]

    # Define schema matching your YAML
    schema = StructType([
        StructField("passengerid", StringType(), False),
        StructField("survived", StringType(), False),
        StructField("pclass", StringType(), False),
        StructField("name", StringType(), True),
        StructField("sex", StringType(), True),
        StructField("age", DoubleType(), True),
        StructField("sibsp", StringType(), True),
        StructField("parch", StringType(), True),
        StructField("ticket", StringType(), True),
        StructField("fare", DoubleType(), True),
        StructField("cabin", StringType(), True),
        StructField("embarked", StringType(), True),
        StructField("op", StringType(), True),
        StructField("is_deleted", BooleanType(), False),
        StructField("event_ts", TimestampType(), True),
        StructField("ingested_at", TimestampType(), False),
        StructField("updated_at", TimestampType(), False),
        StructField("batch_id", StringType(), True)
    ])

    # Create empty DataFrame
    df = spark.createDataFrame([], schema)

    # Write as Iceberg table with Iceberg transform syntax
    df.writeTo(f"glue_catalog.{database_name}.titanic_iceberg") \
        .using("iceberg") \
        .tableProperty("format-version", "2") \
        .tableProperty("write.format.default", "parquet") \
        .partitionedBy(days('event_ts')) \
        .tableProperty("location", f"s3://{bucket_name}/iceberg/{database_name}/titanic_iceberg") \
        .createOrReplace()
