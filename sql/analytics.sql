-- Synapse serverless SQL example. Replace the storage URL before execution.
-- Requires access to the Bronze Parquet files.
SELECT RegionName, Country,
       COUNT_BIG(*) AS order_count,
       SUM(TRY_CAST(TotalAmount AS decimal(18,2))) AS revenue
FROM OPENROWSET(
    BULK 'https://<storage-account>.dfs.core.windows.net/<container>/bronze/**/*.parquet',
    FORMAT = 'PARQUET'
) AS orders
GROUP BY RegionName, Country;
