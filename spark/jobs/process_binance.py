import os
from spark_azure_session import get_spark_session

STORAGE_ACCOUNT = os.environ["AZURE_STORAGE_ACCOUNT_NAME"]

spark = get_spark_session("process_binance")

raw_df = spark.read.json(
    f"abfss://raw@{STORAGE_ACCOUNT}.dfs.core.windows.net/crypto_raw/binance_candles/"
)

clean_df = raw_df.dropDuplicates(["open_time", "symbol"]).na.drop(subset=["close"])

# Delta format mein directly likho, Parquet ki jagah
clean_df.write.format("delta").mode("append").save(
    f"abfss://processed@{STORAGE_ACCOUNT}.dfs.core.windows.net/binance_delta/"
)

print("process_binance.py completed")
spark.stop()