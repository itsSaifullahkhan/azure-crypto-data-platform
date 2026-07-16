"""@bruin
name: crypto_raw.fear_greed_raw
type: python
connection: databricks
materialization:
  type: table
  strategy: append
@bruin"""

import requests
from datetime import datetime


def materialize():
    url = "https://api.alternative.me/fng/"
    response = requests.get(url)
    response.raise_for_status()

    api_data = response.json()["data"]

    rows = []
    for item in api_data:
        rows.append({
            "value": item["value"],
            "value_classification": item["value_classification"],
            "timestamp": item["timestamp"],
            "ingestion_time": datetime.utcnow(),
        })
    return rows
