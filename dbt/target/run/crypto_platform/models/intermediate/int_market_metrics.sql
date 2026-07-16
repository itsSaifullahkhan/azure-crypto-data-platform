create or replace view `dbw_cryptoplat_dev`.`crypto_raw`.`int_market_metrics`
  
  
  
  as
    SELECT
    b.symbol,
    b.close,
    b.close - LAG(b.close) OVER (PARTITION BY b.symbol ORDER BY b.open_time) AS price_change,
    c.market_cap,
    c.total_volume
FROM `dbw_cryptoplat_dev`.`crypto_raw`.`stg_binance_candles` b
LEFT JOIN `dbw_cryptoplat_dev`.`crypto_raw`.`stg_coingecko_market_data` c
  ON LOWER(b.symbol) LIKE CONCAT('%', LOWER(c.symbol), '%')
