import dlt
import requests
from datetime import datetime, timezone

pipeline = dlt.pipeline(
    pipeline_name="binance_ingestion",
    destination="filesystem",
    dataset_name="crypto_raw",
)


def fetch_binance_candles(symbol="BTCUSDT", interval="1m", limit=100):
    url = "https://api.binance.com/api/v3/klines"
    params = {"symbol": symbol, "interval": interval, "limit": limit}
    response = requests.get(url, params=params)
    response.raise_for_status()

    rows = []
    for candle in response.json():
        rows.append({
            "symbol": symbol,
            "open_time": candle[0],
            "open": candle[1],
            "high": candle[2],
            "low": candle[3],
            "close": candle[4],
            "volume": candle[5],
            "close_time": candle[6],
            "ingestion_time": datetime.now(timezone.utc).isoformat(),
        })
    return rows


if __name__ == "__main__":
    data = fetch_binance_candles()
    load_info = pipeline.run(data, table_name="binance_candles")
    print(load_info)
