
  
    
        create or replace table `dbw_cryptoplat_dev`.`crypto_raw`.`fact_streaming_trades`
      
      
    using delta
      
      
      
      
      
      
      
      as
      SELECT * FROM `dbw_cryptoplat_dev`.`crypto_raw`.`stg_streaming_trades`
  