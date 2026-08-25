SELECT 
  device.deviceCategory AS device,
  SUM(product.productRevenue)/1000000 AS revenue_by_device,
  SUM(SUM(product.productRevenue)) OVER()/1000000 AS total_revenue,
  ROUND(
    SUM(product.productRevenue) /
    SUM(SUM(product.productRevenue)) OVER()*100.0,
  2) AS ratio
FROM `bigquery-public-data.google_analytics_sample.ga_sessions_2017*` ,
  UNNEST (hits) hits,
  UNNEST (hits.product) product
WHERE product.productRevenue IS NOT NULL
  AND totals.transactions IS NOT NULL
GROUP BY  device
ORDER BY ratio DESC
 