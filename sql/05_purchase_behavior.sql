WITH data_raw_1 AS(
  SELECT
    FORMAT_DATE('%Y%m', PARSE_DATE('%Y%m%d', date)) AS time,
    ROUND(SUM(totals.pageviews)/COUNT(DISTINCT fullVisitorId),8) AS avg_pageviews_purchase
  FROM `bigquery-public-data.google_analytics_sample.ga_sessions_2017*` ,
    UNNEST (hits) hits,
    UNNEST (hits.product) product
  WHERE product.productRevenue is not null
    AND totals.transactions >=1
    AND _table_suffix BETWEEN '0601' AND '0731'
  GROUP BY FORMAT_DATE('%Y%m', PARSE_DATE('%Y%m%d', date)) 
),
data_raw_2 AS (
  SELECT
    FORMAT_DATE('%Y%m', PARSE_DATE('%Y%m%d', date)) AS time,
    ROUND(SUM(totals.pageviews)/COUNT(DISTINCT fullVisitorId),8) AS avg_pageviews_non_purchase
  FROM `bigquery-public-data.google_analytics_sample.ga_sessions_2017*` ,
    UNNEST (hits) hits,
    UNNEST (hits.product) product
  WHERE product.productRevenue IS NULL
    AND totals.transactions IS NULL
    AND _table_suffix BETWEEN '0601' AND '0731'
  GROUP BY FORMAT_DATE('%Y%m', PARSE_DATE('%Y%m%d', date))
)
SELECT 
  time,
  d1.avg_pageviews_purchase,
  d2.avg_pageviews_non_purchase
FROM data_raw_1 d1
FULL JOIN data_raw_2 d2
USING(time)