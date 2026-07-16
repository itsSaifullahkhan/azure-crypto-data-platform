SELECT
    symbol,
    AVG(price) AS average_trade_price,
    SUM(quantity) AS total_quantity,
    COUNT(*) AS trade_count
FROM {{ ref('stg_streaming_trades') }}
GROUP BY symbol