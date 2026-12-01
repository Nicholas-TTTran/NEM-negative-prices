SELECT
    REGIONID AS region,
    date_trunc('month', SETTLEMENTDATE - INTERVAL 5 MINUTE) AS month,
    AVG(CASE WHEN RRP < 0 THEN 1 ELSE 0 END) AS negative_proportion,
    MEDIAN(RRP) AS median_price,
    COUNT(*) AS n_intervals
FROM dispatch_price
WHERE hour(SETTLEMENTDATE - INTERVAL 5 MINUTE) IN (11, 12) 
GROUP BY region, month
ORDER BY region, month;