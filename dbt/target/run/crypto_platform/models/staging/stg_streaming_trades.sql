create or replace view `dbw_cryptoplat_dev`.`crypto_raw`.`stg_streaming_trades`
  
  
  
  as
    SELECT
    symbol,
    CAST(event_time AS BIGINT) AS event_time,
    CAST(price AS DOUBLE) AS price,
    CAST(quantity AS DOUBLE) AS quantity
FROM crypto_raw.streaming_trades
