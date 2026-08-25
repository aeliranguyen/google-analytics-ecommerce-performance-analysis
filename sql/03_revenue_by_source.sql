-- Q3: Revenue by traffic source
SELECT
  'Week' AS time_type,
  FORMAT_DATE('%Y%V', PARSE_DATE('%Y%m%d', date)) AS time,
  trafficSource.source AS source,
  SUM(product.productRevenue) / 1000000 AS revenue
FROM `bigquery-public-data.google_analytics_sample.ga_sessions_2017*`,
UNNEST(hits) AS hits,
UNNEST(hits.product) AS product
WHERE product.productRevenue IS NOT NULL
  AND DATE_TRUNC(PARSE_DATE('%Y%m%d', date), MONTH) = '2017-06-01'
GROUP BY time_type, time, source

UNION ALL

SELECT
  'Month' AS time_type,
  FORMAT_DATE('%Y%m', PARSE_DATE('%Y%m%d', date)) AS time,
  trafficSource.source AS source,
  SUM(product.productRevenue) / 1000000 AS revenue
FROM `bigquery-public-data.google_analytics_sample.ga_sessions_2017*`,
UNNEST(hits) AS hits,
UNNEST(hits.product) AS product
WHERE product.productRevenue IS NOT NULL
  AND DATE_TRUNC(PARSE_DATE('%Y%m%d', date), MONTH) = '2017-06-01'
GROUP BY time_type, time, source
ORDER BY revenue DESC;
