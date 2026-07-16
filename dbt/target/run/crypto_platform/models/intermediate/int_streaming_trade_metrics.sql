create or replace view `dbw_cryptoplat_dev`.`crypto_raw`.`int_streaming_trade_metrics`
  
  
  
  as
    SELECT
    symbol,
    AVG(price) AS average_trade_price,
    SUM(quantity) AS total_quantity,
    COUNT(*) AS trade_count
FROM `dbw_cryptoplat_dev`.`crypto_raw`.`stg_streaming_trades`
GROUP BY symbol
