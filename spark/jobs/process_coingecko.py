import os
from spark_azure_session import get_spark_session

STORAGE_ACCOUNT = os.environ["AZURE_STORAGE_ACCOUNT_NAME"]

spark = get_spark_session("process_coingecko")

raw_df = spark.read.json(
    f"abfss://raw@{STORAGE_ACCOUNT}.dfs.core.windows.net/crypto_raw/coingecko_market_data/"
)

clean_df = raw_df.dropDuplicates(["id"]).na.drop(subset=["current_price"])

clean_df.write.format("delta").mode("append").save(
    f"abfss://processed@{STORAGE_ACCOUNT}.dfs.core.windows.net/coingecko_delta/"
)

print("process_coingecko.py completed")
spark.stop()