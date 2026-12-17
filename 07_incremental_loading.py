# Databricks notebook source
# Praktični rad: inkrementalno učitavanje porudžbina.
# Preduslov: originalni Setup za 07 Lab i početna tabela orders_bronze.
# Pokrenuti ćelije redom u katalogu kursa; drugi put pokrenuti samo Auto Loader ćeliju prije posljednje provjere.

# COMMAND ----------

# MAGIC %sql
# MAGIC SELECT COUNT(*) AS row_count
# MAGIC FROM orders_bronze;

# COMMAND ----------

catalog = spark.catalog.currentCatalog()
data_path = f"/Volumes/{catalog}/vintage_audio/data"

query = (
    spark.readStream
    .format("cloudFiles")
    .option("cloudFiles.format", "csv")
    .option("header", "true")
    .option("cloudFiles.inferColumnTypes", "true")
    .option("cloudFiles.schemaLocation", f"{data_path}/_schema_orders_bronze")
    .option("pathGlobFilter", "orders_2025_q*.csv")
    .load(data_path)
    .writeStream
    .option("checkpointLocation", f"{data_path}/_ckpt_orders_bronze")
    .trigger(availableNow=True)
    .toTable("orders_bronze")
)

query.awaitTermination()

# COMMAND ----------

# MAGIC %sql
# MAGIC SELECT COUNT(*) AS row_count
# MAGIC FROM orders_bronze;

# COMMAND ----------

# MAGIC %sql
# MAGIC -- After re-running the Auto Loader load, confirm the count is unchanged.
# MAGIC SELECT COUNT(*) AS row_count FROM orders_bronze;
