
  
    
        create or replace table `dbw_cryptoplat_dev`.`crypto_raw`.`streaming_market_summary`
      
      
    using delta
      
      
      
      
      
      
      
      as
      SELECT * FROM `dbw_cryptoplat_dev`.`crypto_raw`.`int_streaming_trade_metrics`
  