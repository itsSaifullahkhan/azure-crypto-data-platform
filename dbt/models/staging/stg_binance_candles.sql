SELECT
    symbol,
    CAST(open_time AS BIGINT) AS open_time,
    CAST(open AS DOUBLE) AS open,
    CAST(high AS DOUBLE) AS high,
    CAST(low AS DOUBLE) AS low,
    CAST(close AS DOUBLE) AS close,
    CAST(volume AS DOUBLE) AS volume,
    CAST(close_time AS BIGINT) AS close_time
FROM crypto_raw.binance_candles
