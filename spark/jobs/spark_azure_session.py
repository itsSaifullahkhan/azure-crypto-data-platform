import os
from pyspark.sql import SparkSession


def get_spark_session(app_name="crypto_spark_job"):
    storage_account = os.environ["AZURE_STORAGE_ACCOUNT_NAME"]
    storage_key = os.environ["AZURE_STORAGE_ACCOUNT_KEY"]

    return (
        SparkSession.builder
        .appName(app_name)
        .config(f"fs.azure.account.key.{storage_account}.dfs.core.windows.net", storage_key)
        .getOrCreate()
    )
