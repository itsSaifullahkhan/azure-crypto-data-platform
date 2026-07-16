from dotenv import load_dotenv
load_dotenv()

import os
import json
from kafka import KafkaConsumer
from azure.storage.filedatalake import DataLakeServiceClient
from datetime import datetime, timezone

EVENTHUB_NAMESPACE = os.environ["EVENTHUB_NAMESPACE"]
EVENTHUB_NAME = os.environ["EVENTHUB_NAME"]
EVENTHUB_CONN_STRING = os.environ["EVENTHUB_CONNECTION_STRING"]
STORAGE_CONN_STRING = os.environ["AZURE_STORAGE_CONNECTION_STRING"]

consumer = KafkaConsumer(
    EVENTHUB_NAME,
    bootstrap_servers=f"{EVENTHUB_NAMESPACE}.servicebus.windows.net:9093",
    security_protocol="SASL_SSL",
    sasl_mechanism="PLAIN",
    sasl_plain_username="$ConnectionString",
    sasl_plain_password=EVENTHUB_CONN_STRING,
    value_deserializer=lambda v: json.loads(v.decode("utf-8")),
    auto_offset_reset="earliest",
    group_id="crypto-consumer-group",
)

service_client = DataLakeServiceClient.from_connection_string(STORAGE_CONN_STRING)
file_system_client = service_client.get_file_system_client(file_system="raw")

if __name__ == "__main__":
    for message in consumer:
        trade = message.value
        filename = f"streaming/trades/{datetime.now(timezone.utc).isoformat()}.json"

        file_client = file_system_client.create_file(filename)
        data = json.dumps(trade).encode("utf-8")
        file_client.append_data(data, offset=0, length=len(data))
        file_client.flush_data(len(data))

        print(f"Written: {filename}")