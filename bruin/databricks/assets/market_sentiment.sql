/* @bruin
name: crypto_raw.market_sentiment
type: databricks.sql
connection: databricks
materialization:
  type: table
depends:
  - crypto_raw.fear_greed_raw
columns:
  - name: sentiment_score
    type: integer
    checks:
      - name: not_null
      - name: positive
      - name: accepted_range
        value: [0, 100]
  - name: sentiment_category
    type: varchar
    checks:
      - name: not_null
      - name: accepted_values
        value: ["Extreme Fear", "Fear", "Neutral", "Greed", "Extreme Greed"]
  - name: event_time
    type: timestamp
    checks:
      - name: not_null
@bruin */

SELECT
    CAST(value AS INT) AS sentiment_score,
    value_classification AS sentiment_category,
    TIMESTAMP(FROM_UNIXTIME(CAST(timestamp AS BIGINT))) AS event_time,
    CURRENT_TIMESTAMP() AS ingestion_time
FROM
    dbw_cryptoplat_dev.ingestr_staging.fear_greed_raw