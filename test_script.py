from pyspark.sql import SparkSession
from pyspark.context import SparkContext
# from awsglue.context import GlueContext
from pyspark.sql.functions import *
from pyspark.sql.types import *
import json

spark = SparkSession.builder.appName("test").getOrCreate()
# sc = SparkContext()
# glueContext = GlueContext(sc)
# spark = glueContext.spark_session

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

df = spark.read.json(path="titanic-parquet.json", schema=schema, lineSep='\n')
df.show()
