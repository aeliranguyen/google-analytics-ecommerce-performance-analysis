# E-commerce Analytics — Traffic, Funnel & Revenue

**BigQuery • SQL**

## Project Overview

This project analyzes Google Analytics e-commerce data to understand **website traffic, acquisition channels, customer purchasing behavior, revenue performance, product affinity, and conversion funnel performance**.

The project answers 10 business questions using BigQuery SQL and focuses on turning nested Google Analytics data into business-oriented metrics.

## Dataset

- **Source:** Google Analytics Sample — BigQuery Public Dataset
- **Table:** `bigquery-public-data.google_analytics_sample.ga_sessions_2017*`
- **Platform:** Google BigQuery
- **Language:** SQL

---

# Business Questions & Results

## Q1 — Monthly Traffic Performance

**Question:** How did visits, pageviews and transactions change from January to March 2017?

| Month | Visits | Pageviews | Transactions |
|---|---:|---:|---:|
| 2017-01-01 | 64,694 | 257,708 | 713 |\n| 2017-02-01 | 62,192 | 233,373 | 733 |\n| 2017-03-01 | 69,931 | 259,522 | 993 |\n
### Key insight
March recorded the highest traffic and transaction volume in the three-month period, reaching **69,931 visits, 259,522 pageviews and 993 transactions**.

---

## Q2 — Traffic Source Performance

**Question:** Which traffic sources generated the most visits and what was their bounce rate?

| Source | Visits | Bounces | Bounce rate |
|---|---:|---:|---:|
| google | 38,400 | 19,798 | 51.56% |\n| (direct) | 19,891 | 8,606 | 43.27% |\n| youtube.com | 6,351 | 4,238 | 66.73% |\n| analytics.google.com | 1,972 | 1,064 | 53.96% |\n| Partners | 1,788 | 936 | 52.35% |\n| m.facebook.com | 669 | 430 | 64.28% |\n| google.com | 368 | 183 | 49.73% |\n| dfa | 302 | 124 | 41.06% |\n| sites.google.com | 230 | 97 | 42.17% |\n| facebook.com | 191 | 102 | 53.40% |\n
### Key insight
**Google** was the largest traffic source with **38,400 visits**. **YouTube.com** had a relatively high bounce rate of **66.73%**, compared with **43.27%** for Direct traffic.

---

## Q3 — Revenue by Traffic Source

**Question:** How did revenue vary by traffic source in June 2017?

### Monthly revenue

| Source | Revenue |
|---|---:|
| (direct) | $97,333.62 |\n| google | $18,757.18 |\n| dfa | $8,862.23 |\n| mail.google.com | $2,563.13 |\n| search.myway.com | $105.94 |\n| groups.google.com | $101.96 |\n| chat.google.com | $74.03 |\n| dealspotr.com | $72.95 |\n| mail.aol.com | $64.85 |\n| phandroid.com | $52.95 |\n| sites.google.com | $39.17 |\n| google.com | $23.99 |\n| yahoo | $20.39 |\n| youtube.com | $16.99 |\n| bing | $13.98 |\n| l.facebook.com | $12.48 |\n
### Key insight
**Direct traffic generated $97,333.62**, substantially more revenue than Google at **$18,757.18** in the June monthly result.

---

## Q4 — Conversion Rate by Traffic Source

**Question:** Which traffic sources had the highest conversion rate, considering sources with at least 50 transactions?

| Source | Visits | Transactions | Conversion rate |
|---|---:|---:|---:|
| dfa | 2,728 | 72 | 3% |\n| (direct) | 189,447 | 4,697 | 2% |\n| google | 179,804 | 1,661 | 1% |\n
### Key insight
**DFA had the highest conversion rate at 3%**, compared with 2% for Direct and 1% for Google.

---

## Q5 — Purchasing vs Non-Purchasing User Behavior

**Question:** Do purchasing users show different browsing behavior from non-purchasing users?

| Month | Avg. pageviews — purchasing | Avg. pageviews — non-purchasing |
|---|---:|---:|
| 201707.0 | 124.24 | 334.06 |\n| 201706.0 | 94.02 | 316.87 |\n
### Key insight
Non-purchasing users had substantially more average pageviews per user than purchasing users in both June and July. This indicates that **more browsing did not necessarily correspond to purchasing** in this dataset.

---

## Q6 — Average Transactions per Purchasing User

**Question:** How many transactions does a purchasing user generate on average in July 2017?

| Month | Avg. transactions per user |
|---|---:|
| 201707.0 | 4.1639 |\n
### Key insight
Purchasing users generated an average of **4.1639 transactions per user** in July 2017 according to the query result.

---

## Q7 — Revenue Contribution by Device

**Question:** Which devices contribute the most revenue?

| Device | Revenue | Revenue share |
|---|---:|---:|
| desktop | $992,391.51 | 96.41% |\n| mobile | $32,694.64 | 3.18% |\n| tablet | $4,229.72 | 0.41% |\n
### Key insight
**Desktop generated 96.41% of total revenue**, while mobile contributed 3.18% and tablet 0.41%.

---

## Q8 — Product Affinity

**Question:** What other products were purchased by customers who purchased *YouTube Men's Vintage Henley* in July 2017?

| Other purchased product | Quantity |
|---|---:|
| Google Sunglasses | 20 |\n| Google Women's Vintage Hero Tee Black | 7 |\n| SPF-15 Slim & Slender Lip Balm | 6 |\n| Google Women's Short Sleeve Hero Tee Red Heather | 4 |\n| YouTube Men's Fleece Hoodie Black | 3 |\n| Google Men's Short Sleeve Badge Tee Charcoal | 3 |\n| Android Wool Heather Cap Heather/Black | 2 |\n| Crunch Noise Dog Toy | 2 |\n| YouTube Twill Cap | 2 |\n| Recycled Mouse Pad | 2 |\n
### Key insight
**Google Sunglasses** was the most frequently purchased other product, with **20 units**.

### SQL approach

The query first creates a distinct buyer cohort using `fullVisitorId` for customers who purchased the target product. It then joins this buyer list back to product-level transaction data, excludes the target product itself, and aggregates `productQuantity`.

This supports a **customer-level product affinity / cross-selling** analysis.

---

## Q9 — E-commerce Conversion Funnel

**Question:** How does the product-view → add-to-cart → purchase funnel perform?

| Month | Product views | Add to cart | Purchases | Add-to-cart rate | Purchase rate |
|---|---:|---:|---:|---:|---:|
| 201701.0 | 25,787 | 7,342 | 2,143 | 28.47% | 8.31% |\n| 201702.0 | 21,489 | 7,360 | 2,060 | 34.25% | 9.59% |\n| 201703.0 | 23,549 | 8,782 | 2,977 | 37.29% | 12.64% |\n
### Key insight
Funnel performance improved across the period. Add-to-cart rate increased from **28.47% to 37.29%**, while purchase rate increased from **8.31% to 12.64%**.

---

## Q10 — Weekly & Cumulative Revenue

**Question:** How did weekly and cumulative revenue evolve from May to July 2017?

| Week | Weekly revenue | Cumulative revenue |
|---|---:|---:|
| 201718.0 | $32,588.71 | $32,588.71 |\n| 201719.0 | $34,741.41 | $67,330.12 |\n| 201720.0 | $27,606.74 | $94,936.86 |\n| 201721.0 | $20,198.54 | $115,135.40 |\n| 201722.0 | $31,789.52 | $146,924.92 |\n| 201723.0 | $19,751.87 | $166,676.79 |\n| 201724.0 | $45,053.91 | $211,730.70 |\n| 201725.0 | $28,583.26 | $240,313.96 |\n| 201726.0 | $24,813.41 | $265,127.37 |\n| 201727.0 | $20,437.74 | $285,565.11 |\n| 201728.0 | $41,250.80 | $326,815.91 |\n| 201729.0 | $57,111.46 | $383,927.37 |\n| 201730.0 | $29,493.94 | $413,421.31 |\n| 201731.0 | $11,836.39 | $425,257.70 |\n
### Key insight
Cumulative revenue increased throughout the analyzed period, reaching **$425,257.70** by week 201731. The highest weekly revenue was **$57,111.46** in week 201729.

---

# Key Business Findings

1. **Traffic and transactions increased** from January to March, with March reaching the highest levels.
2. **Google was the largest traffic source by volume**, while YouTube.com showed a relatively high bounce rate.
3. **Direct traffic was the strongest revenue contributor** in the June monthly analysis.
4. **DFA had the highest conversion rate** among sources meeting the 50-transaction threshold.
5. **Non-purchasing users generated more pageviews per user** than purchasing users in the analyzed period.
6. **Desktop dominated revenue contribution**, accounting for 96.41%.
7. **Google Sunglasses was the top other product** purchased by customers who bought YouTube Men's Vintage Henley.
8. **Conversion funnel rates improved** across January–March.
9. **Cumulative revenue reached $425.3K** by the end of the analyzed May–July period.

# Business Applications

The analysis can support:

- Traffic-source optimization
- Conversion-rate monitoring
- E-commerce funnel improvement
- Device prioritization for UX optimization
- Product recommendation and cross-selling
- Revenue trend monitoring

# SQL Skills Demonstrated

- CTEs
- `JOIN` / `LEFT JOIN` / `FULL JOIN`
- `UNNEST()` for nested Google Analytics data
- `DISTINCT`
- `CASE WHEN`
- Aggregations
- Date parsing and formatting
- Subqueries
- Window functions
- `GROUP BY` / `HAVING`
- Conditional aggregation

# Repository Structure

```text
google-analytics-ecommerce-performance-analysis/
│
├── README.md
│
├── sql/
│   ├── 01_traffic_performance.sql
│   ├── 02_traffic_source.sql
│   ├── 03_revenue_by_source.sql
│   ├── 04_conversion_by_source.sql
│   ├── 05_purchase_behavior.sql
│   ├── 06_transactions_per_user.sql
│   ├── 07_revenue_by_device.sql
│   ├── 08_product_affinity.sql
│   ├── 09_conversion_funnel.sql
│   └── 10_cumulative_revenue.sql
│
└── results/
    ├── 01_traffic_performance.csv
    ├── 02_traffic_source.csv
    ├── 03_revenue_by_source.csv
    ├── 04_conversion_by_source.csv
    ├── 05_purchase_behavior.csv
    ├── 06_transactions_per_user.csv
    ├── 07_revenue_by_device.csv
    ├── 08_product_affinity.csv
    ├── 09_conversion_funnel.csv
    └── 10_cumulative_revenue.csv

```

# Project Takeaway

This project demonstrates how **BigQuery SQL** can transform nested Google Analytics data into business-focused analysis across **traffic, acquisition, customer behavior, product affinity, revenue and conversion performance**.
