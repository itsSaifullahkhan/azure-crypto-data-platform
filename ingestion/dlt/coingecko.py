import dlt
import requests
from datetime import datetime, timezone

pipeline = dlt.pipeline(
    pipeline_name="coingecko_ingestion",
    destination="filesystem",
    dataset_name="crypto_raw",
)


def fetch_market_data():
    url = "https://api.coingecko.com/api/v3/coins/markets"
    params = {"vs_currency": "usd", "order": "market_cap_desc", "per_page": 50, "page": 1}
    response = requests.get(url, params=params)
    response.raise_for_status()

    rows = []
    for coin in response.json():
        rows.append({
            "id": coin["id"],
            "symbol": coin["symbol"],
            "name": coin["name"],
            "current_price": coin["current_price"],
            "market_cap": coin["market_cap"],
            "total_volume": coin["total_volume"],
            "ingestion_time": datetime.now(timezone.utc).isoformat(),
        })
    return rows


if __name__ == "__main__":
    data = fetch_market_data()
    load_info = pipeline.run(data, table_name="coingecko_market_data")
    print(load_info)
