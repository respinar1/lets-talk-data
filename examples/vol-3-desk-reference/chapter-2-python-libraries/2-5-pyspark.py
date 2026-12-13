# Let's Talk Data: A Data Engineering Study Guide, Volume 3: The Desk Reference
# 2.5 PySpark. Needs pyspark, Java, and an orders.csv file.

from pyspark.sql import SparkSession, functions as F, Window
spark = SparkSession.builder.appName("orders").getOrCreate()
orders = spark.read.csv("orders.csv", header=True, inferSchema=True)
per_customer = (orders
    .filter(F.col("status") == "paid")
    .groupBy("customer_id")
    .agg(F.sum("total").alias("spent")))
w = Window.partitionBy("customer_id").orderBy("order_date")
numbered = orders.withColumn("rn", F.row_number().over(w))
per_customer.write.mode("overwrite").parquet("out/per_customer")
