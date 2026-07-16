from dotenv import load_dotenv
load_dotenv()

import os
import json
import websocket
from kafka import KafkaProducer

EVENTHUB_NAMESPACE = os.environ["EVENTHUB_NAMESPACE"]
EVENTHUB_NAME = os.environ["EVENTHUB_NAME"]
EVENTHUB_CONN_STRING = os.environ["EVENTHUB_CONNECTION_STRING"]

producer = KafkaProducer(
    bootstrap_servers=f"{EVENTHUB_NAMESPACE}.servicebus.windows.net:9093",
    security_protocol="SASL_SSL",
    sasl_mechanism="PLAIN",
    sasl_plain_username="$ConnectionString",
    sasl_plain_password=EVENTHUB_CONN_STRING,
    value_serializer=lambda v: json.dumps(v).encode("utf-8"),
)


def on_message(ws, message):
    data = json.loads(message)
    trade = {
        "event_time": data.get("E"),
        "price": data.get("p"),
        "quantity": data.get("q"),
        "symbol": data.get("s"),
    }
    producer.send(EVENTHUB_NAME, value=trade)
    print("sent:", trade)


def on_open(ws):
    print("WebSocket connected")


if __name__ == "__main__":
    ws_url = "wss://stream.binance.com:9443/ws/btcusdt@trade"
    ws = websocket.WebSocketApp(ws_url, on_message=on_message, on_open=on_open)
    ws.run_forever()