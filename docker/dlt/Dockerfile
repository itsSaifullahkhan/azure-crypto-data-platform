FROM python:3.11-slim

WORKDIR /app

COPY ingestion/dlt/requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY ingestion/dlt .
