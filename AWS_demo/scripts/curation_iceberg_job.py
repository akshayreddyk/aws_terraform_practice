import sys
from awsglue.context import GlueContext
from awsglue.utils import getResolvedOptions
from awsglue.job import Job
from pyspark.context import SparkContext
from pyspark.sql.types import *
import logging
log = logging.getLogger(__name__)
log.info("Creating Spark Context")

from pyspark.sql.functions import days, months, years, current_timestamp, lit, col

sc = SparkContext()
glueContext = GlueContext(sc)
spark = glueContext.spark_session


def process_data(db_name, source_table_name):
    # Read data from S3
    log.info("Reading data from S3")
    # schema: StructType = glueContext.get_catalog_schema_as_spark_schema(
    #     database=db_name,
    #     table_name=source_table_name)
    schema = StructType([StructField('PassengerId', StringType(), True),
                         StructField('Survived', StringType(), True),
                         StructField('Pclass', StringType(), True),
                         StructField('Name', StringType(), True),
                         StructField('Sex', StringType(), True),
                         StructField('Age', DoubleType(), True),
                         StructField('SibSp', StringType(), True),
                         StructField('Parch', StringType(), True),
                         StructField('Ticket', StringType(), True),
                         StructField('Fare', DoubleType(), True),
                         StructField('Cabin', StringType(), True),
                         StructField('Embarked', StringType(), True)])
    df = spark.read.json(path="s3://terraform-test-bucket-20250501/passengers_json/*", schema=schema)

    # Add required columns
    df = df.withColumn("event_ts", current_timestamp()) \
        .withColumn("ingested_at", current_timestamp()) \
        .withColumn("updated_at", current_timestamp()) \
        .withColumn("is_deleted", lit(False)) \
        .withColumn("batch_id", lit("batch_1")) \
        .withColumn("op", lit("I"))

    log.info(f"Records read: {df.count()}")

    # Write as Iceberg table with Iceberg transform syntax
    # df.writeTo(f"glue_catalog.{db_name}.titanic_iceberg") \
    #     .using("iceberg") \
    #     .tableProperty("format-version", "2") \
    #     .tableProperty("write.format.default", "parquet") \
    #     .partitionedBy(days('event_ts')) \
    #     .tableProperty("location", f"s3://{bucket_name}/iceberg/{db_name}/titanic_iceberg") \
    #     .createOrReplace()
    (df.mergeInto(f"glue_catalog.{db_name}.titanic_iceberg", col("PassengerId"))
     .whenMatched()
     .updateAll()
     .whenNotMatched()
     .insertAll()
     .merge())


if __name__ == "__main__":
    args = getResolvedOptions(sys.argv, ['JOB_NAME', 'database_name', 'bucket_name'])
    database_name = args['database_name']
    bucket_name = args['bucket_name']
    source_table_name = "passengers_passengers_json"
    process_data(database_name, source_table_name)
    log.info("Job run completed")
