SELECT
    id,
    symbol,
    name,
    CAST(current_price AS DOUBLE) AS current_price,
    CAST(market_cap AS DOUBLE) AS market_cap,
    CAST(total_volume AS DOUBLE) AS total_volume
FROM crypto_raw.coingecko_market_data
