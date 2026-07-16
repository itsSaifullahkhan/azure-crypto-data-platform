import os
from spark_azure_session import get_spark_session

STORAGE_ACCOUNT = os.environ["AZURE_STORAGE_ACCOUNT_NAME"]

spark = get_spark_session("process_streaming_trades")

raw_df = spark.read.json(
    f"abfss://raw@{STORAGE_ACCOUNT}.dfs.core.windows.net/streaming/trades/"
)

clean_df = raw_df.dropDuplicates(["event_time", "symbol"]).na.drop(subset=["price"])

clean_df.write.format("delta").mode("append").save(
    f"abfss://processed@{STORAGE_ACCOUNT}.dfs.core.windows.net/streaming_trades_delta/"
)

print("process_streaming_trades.py completed")
spark.stop()