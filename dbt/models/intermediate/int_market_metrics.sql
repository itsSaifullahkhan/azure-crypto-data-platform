SELECT
    b.symbol,
    b.close,
    b.close - LAG(b.close) OVER (PARTITION BY b.symbol ORDER BY b.open_time) AS price_change,
    c.market_cap,
    c.total_volume
FROM {{ ref('stg_binance_candles') }} b
LEFT JOIN {{ ref('stg_coingecko_market_data') }} c
  ON LOWER(b.symbol) LIKE CONCAT('%', LOWER(c.symbol), '%')
