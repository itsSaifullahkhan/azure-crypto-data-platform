
  
    
        create or replace table `dbw_cryptoplat_dev`.`crypto_raw`.`fact_prices`
      
      
    using delta
      
      
      
      
      
      
      
      as
      SELECT * FROM `dbw_cryptoplat_dev`.`crypto_raw`.`int_market_metrics`
  