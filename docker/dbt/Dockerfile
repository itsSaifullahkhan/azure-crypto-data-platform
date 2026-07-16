FROM python:3.11-slim

WORKDIR /app

RUN pip install --no-cache-dir \
    dbt-databricks==1.7.3 \
    databricks-sdk==0.20.0

COPY dbt /app
CMD ["dbt", "--version"]