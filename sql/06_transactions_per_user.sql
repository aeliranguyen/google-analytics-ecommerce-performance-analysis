-- Q6: Average total transactions per purchasing user
SELECT
  FORMAT_DATE('%Y%m', PARSE_DATE('%Y%m%d', date)) AS time,
  ROUND(SUM(totals.transactions)/COUNT(DISTINCT fullVisitorId),9) AS Avg_total_transactions_per_user
FROM `bigquery-public-data.google_analytics_sample.ga_sessions_2017*` ,
  UNNEST (hits) hits,
  UNNEST (hits.product) product
WHERE product.productRevenue is not null
  AND totals.transactions >=1
  AND FORMAT_DATE('%Y%m', PARSE_DATE('%Y%m%d', date)) = '201707'
GROUP BY FORMAT_DATE('%Y%m', PARSE_DATE('%Y%m%d', date))
