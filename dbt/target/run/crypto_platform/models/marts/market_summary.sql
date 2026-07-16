
  
    
        create or replace table `dbw_cryptoplat_dev`.`crypto_raw`.`market_summary`
      
      
    using delta
      
      
      
      
      
      
      
      as
      SELECT
    symbol,
    AVG(close) AS avg_close,
    MAX(close) AS max_close,
    MIN(close) AS min_close
FROM `dbw_cryptoplat_dev`.`crypto_raw`.`int_market_metrics`
GROUP BY symbol
  