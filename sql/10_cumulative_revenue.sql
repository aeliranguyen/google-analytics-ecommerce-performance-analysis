-- Q10: Weekly and cumulative revenue
WITH weekly AS (
  SELECT
    FORMAT_DATE('%Y%V', PARSE_DATE('%Y%m%d', date)) AS week,
    ROUND(SUM(product.productRevenue) / 1000000, 2) AS weekly_revenue
  FROM `bigquery-public-data.google_analytics_sample.ga_sessions_2017*`,
  UNNEST(hits) AS hits,
  UNNEST(hits.product) AS product
  WHERE product.productRevenue IS NOT NULL
    AND _TABLE_SUFFIX BETWEEN '0501' AND '0731'
  GROUP BY week
)

SELECT
  week,
  weekly_revenue,
  ROUND(SUM(weekly_revenue) OVER(ORDER BY week), 2) AS cumulative_revenue
FROM weekly
ORDER BY week;
