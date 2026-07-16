SELECT
    symbol,
    AVG(close) AS avg_close,
    MAX(close) AS max_close,
    MIN(close) AS min_close
FROM {{ ref('int_market_metrics') }}
GROUP BY symbol
