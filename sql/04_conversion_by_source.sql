-- Q4: Conversion rate by traffic source
SELECT
  trafficSource.source AS source,
  SUM(totals.visits) AS visits,
  SUM(totals.transactions) AS transactions,
  ROUND((SUM(totals.transactions) / SUM(totals.visits) * 100.0), 0) AS conversion_rate
FROM `bigquery-public-data.google_analytics_sample.ga_sessions_2017*`
GROUP BY trafficSource.source
HAVING SUM(totals.transactions) >= 50
ORDER BY conversion_rate DESC;
