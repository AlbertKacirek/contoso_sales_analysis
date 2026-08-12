# Contoso Sales Analysis

**SQL customer analytics project focused on segmentation, cohort performance, and retention.**

## Overview

This project analyzes Contoso sales data to better understand customer value, revenue trends, and retention behavior. The analysis focuses on customer segmentation, cohort performance, and customer churn to identify opportunities for improving retention and long-term revenue.

The project uses SQL techniques including CTEs, window functions, aggregations, percentile calculations, and conditional logic to transform transaction-level sales data into business-focused insights.

## Dataset

This project uses the **Contoso 100K** dataset from Luke Barousse's Intermediate SQL for Data Analytics course. The dataset contains transactional sales and customer information from Contoso, a fictional retail company.

The analysis primarily uses:

- `sales` — transaction-level sales data including orders, quantities, prices, and exchange rates
- `customer` — customer demographic information including name, age, and country

A reusable `cohort_analysis` view was created from these tables to support the customer segmentation, cohort, and retention analyses.

**Dataset Source:** [Contoso 100K — Luke Barousse Intermediate SQL Course](https://github.com/lukebarousse/Int_SQL_Data_Analytics_Course/releases)

**Course Repository:** [Intermediate SQL for Data Analytics](https://github.com/lukebarousse/Int_SQL_Data_Analytics_Course)

## Tools Used

- **PostgreSQL** — SQL querying, transformations, views, and analytical calculations
- **DBeaver** — database exploration and SQL development
- **Visual Studio Code** — project organization and README documentation
- **Python / Matplotlib** — data visualization
- **GitHub** — repository hosting and project documentation

## Business Questions

1. **Customer Segmentation Analysis**: How does customer lifetime value vary across different customer segments?
2. **Cohort Analysis**: How does customer value vary across different acquisition cohorts?
3. **Retention Analysis**: How do customer retention and churn rates vary across different cohorts?

## Key Metrics

- **Total observed customer LTV:** $206.4M
- **High-Value customer LTV share:** 65.6%
- **Active customers:** 4,441
- **Churned customers:** 42,472
- **Overall active rate:** 9.5%
- **Overall churn rate:** 90.5%

## Data Preparation

A reusable SQL view, `cohort_analysis`, was created as the foundation for the analysis. The view:

- Aggregates transaction-level sales into customer-date level metrics
- Calculates net revenue and distinct order count
- Identifies each customer's first purchase date
- Assigns customers to an acquisition cohort based on first purchase year
- Combines sales metrics with customer information

View: [cohort_analysis_view](./sql/00_cohort_analysis_view.sql)

## Analysis Approach
### 1. Customer Segmentation Analysis
- Calculated observed customer lifetime value based on historical net revenue
- Used the 25th and 75th percentiles to classify customers into Low-, Mid-, and High-Value segments
- Compared total and average customer lifetime value across each segment

Query: [customer_segmentation_analysis](./sql/01_customer_segmentation_analysis.sql)

### 2. Cohort Analysis
- Tracked revenue and customer count per cohort
- Cohorts were grouped by year of first purchase
- Compared customer count, revenue, and average revenue per customer across cohorts

Query: [cohort_analysis](./sql/02_cohort_analysis.sql)

### 3. Retention Analysis
- Identified each customer's most recent purchase using a window function
- Classified customers as Active or Churned based on a six-month inactivity threshold
- Compared retention and churn rates across customer cohort years

Query: [retention_analysis](./sql/03_retention_analysis.sql)

## 1. Customer Segmentation Analysis

### Visualization

![Customer Segmentation Analysis](./images/customer_ltv_by_segment.png)

### Key Findings

- High-Value customers generate approximately **65.6% of total LTV**, contributing about **$135.4M**.
- Mid-Value customers contribute approximately **32.3% of total LTV**, generating about **$66.6M**.
- Low-Value customers account for only around **2.1% of total LTV**, contributing approximately **$4.3M**.
- Total customer lifetime value across all three segments is approximately **$206.4M**.
- The results show that customer value is highly concentrated in the High-Value segment.

### Business Insights

- **High-Value Segment (65.6% of LTV):** This segment is the main driver of customer value and should be prioritized for retention and loyalty initiatives.
- **Mid-Value Segment (32.3% of LTV):** This group represents a strong growth opportunity. Targeted promotions and personalized offers may help move more of these customers into the High-Value segment.
- **Low-Value Segment (2.1% of LTV):** Although this segment contributes relatively little value, increasing purchase frequency or engagement could improve its overall contribution.
- The large difference between the High-Value and Low-Value segments suggests that marketing resources should not be distributed equally across all customers.

## 2. Cohort Analysis

### Visualization

![Cohort Analysis](./images/customer_revenue_by_cohort.png)

### Key Findings
- Observed revenue per customer generally declines across newer acquisition cohorts.
- 2022–2024 cohorts currently generate less revenue per customer than several of the stronger earlier cohorts.
- Because older cohorts have had more time to accumulate repeat purchases, part of this difference may reflect shorter customer lifetimes among newer cohorts.

### Business Insights
- Newer cohorts currently show lower observed revenue per customer, suggesting an opportunity to improve customer monetization after acquisition.
- Because newer cohorts have had less time to generate repeat purchases, cohort performance should also be compared over equal post-acquisition periods before concluding that customer quality has declined.
- Improving repeat purchasing, retention, and average order value could help increase the long-term value of newer customer cohorts.

## 3. Retention Analysis

### Visualizations

![Customer Churn Rate](./images/customer_churn_rate.png)
![Customer Retention by Cohort Year](./images/customer_retention_by_year.png)

### Key Findings

- Overall customer churn is very high, with 42,472 churned customers (90.5%) compared with only 4,441 active customers (9.5%).
- Churn remains consistently high across all cohort years from 2015 to 2023, ranging from approximately 89.6% to 91.6%.
- The 2022 cohort shows the strongest retention, with 10.4% active customers and 89.6% churned customers.
- The 2015 cohort shows the weakest retention, with only 8.4% active customers and approximately 91.6% churned customers.
- Retention rates remain relatively stable across cohorts, suggesting that the high level of churn is a persistent pattern rather than an issue limited to a specific acquisition year.

### Business Insights

- The consistently high churn rate suggests that customer retention is a major business challenge, with only about one in ten eligible customers remaining active.
- Because churn levels are similar across nearly every cohort, the issue appears to be systemic rather than cohort-specific, indicating a need to investigate the overall customer experience and repeat-purchase behavior.
- The slightly stronger retention performance of the 2022 cohort may provide useful insights into which products, promotions, acquisition channels, or customer experiences were more effective during that period.
- Increasing repeat purchases and extending customer relationships could have a significant impact on long-term revenue because a relatively small improvement in retention would affect a large number of currently churned customers.
- Further analysis should focus on purchase frequency, time between orders, customer value, and churn patterns by segment to identify which customers are most likely to be retained and where retention efforts should be prioritized.

## Strategic Recommendations

- **Prioritize High-Value customer retention**: High-Value customers generate approximately 65.6% of total customer LTV, making this segment the most important group to protect through loyalty programs, personalized offers, and retention initiatives.
- **Develop Mid-Value customers**: Mid-Value customers contribute approximately 32.3% of total LTV and represent the strongest opportunity for growth. Upselling, cross-selling, and targeted promotions could help move more of these customers into the High-Value segment.
- **Improve overall customer retention**: With approximately 90.5% of eligible customers classified as churned, increasing repeat purchases and reducing customer inactivity should be a major business priority.
- **Investigate successful retention cohorts**: The 2022 cohort has the highest retention rate at approximately 10.4%, making it useful to investigate what products, promotions, or customer behaviors may have contributed to its stronger performance.
- **Monitor newer cohort performance**: Newer cohorts currently show lower observed revenue per customer. Compare cohorts over equal customer-lifetime periods and focus on improving repeat purchases, retention, and average order value.
- **Monitor customer movement over time**: Track changes in customer value segments, cohort revenue, and retention rates regularly to identify declining customer behavior earlier and adjust marketing strategies accordingly.

## Limitations

- Customer LTV represents observed historical net revenue and does not predict future customer value.
- Older acquisition cohorts have had more time to generate repeat purchases than newer cohorts, so revenue-per-customer comparisons should be interpreted with this difference in observation time in mind.
- Churn is defined using a six-month inactivity threshold and therefore represents behavioral inactivity rather than confirmed permanent customer loss.
- Customers acquired within the six months preceding the analysis date were excluded from retention analysis because they had not yet had sufficient time to meet the churn threshold.

## How to Run

1. Load the Contoso dataset into PostgreSQL.
2. Run `00_cohort_analysis_view.sql` to create the analytical view.
3. Run the analysis queries in order:
   - `01_customer_segmentation_analysis.sql`
   - `02_cohort_analysis.sql`
   - `03_retention_analysis.sql`
4. Review the results alongside the visualizations in the `images` folder.

## Project Structure

```text
contoso-sales-analysis/
│
├── README.md
│
├── sql/
│   ├── 00_cohort_analysis_view.sql
│   ├── 01_customer_segmentation_analysis.sql
│   ├── 02_cohort_analysis.sql
│   └── 03_retention_analysis.sql
│
└── images/
    ├── customer_churn_rate.png
    ├── customer_ltv_by_segment.png
    ├── customer_retention_by_year.png
    └── customer_revenue_by_cohort.png
```

## Technical Details

- **CTEs:** Used to break complex analyses into smaller and more manageable query steps
- **Aggregate Functions:** Used `SUM()`, `AVG()`, `COUNT()`, and `COUNT(DISTINCT ...)` to calculate revenue, customer counts, and unique order metrics
- **Window Functions:** Used `ROW_NUMBER()` and `MIN() OVER (PARTITION BY ...)` to analyze customer purchase history and cohort membership
- **Percentile Analysis:** Used `PERCENTILE_CONT()` to calculate the 25th and 75th percentile customer value thresholds
- **Customer Segmentation:** Classified customers into High-, Mid-, and Low-Value groups based on historical customer revenue
- **Cohort Analysis:** Grouped customers by the year of their first purchase to compare cohort performance
- **Retention Analysis:** Classified eligible customers as Active or Churned using a six-month inactivity threshold
- **Conditional Logic:** Used `CASE` expressions to assign customer segments and churn status
- **Date Analysis:** Used intervals, date arithmetic, and `EXTRACT()` to analyze purchasing behavior over time
- **Analysis Date:** April 20, 2024
- **Churn Definition:** Customers were classified as Churned if their most recent purchase occurred more than six months before the analysis date of April 20, 2024.
- **Eligibility Window:** Customers acquired within the most recent six months were excluded from churn analysis to ensure they had sufficient time to demonstrate repeat purchasing behavior.

## Acknowledgments

This project was inspired by Luke Barousse's **Intermediate SQL for Data Analytics** course. The course provided the Contoso 100K dataset and the foundation for practicing intermediate SQL concepts.

I used the project to apply and further develop SQL skills including CTEs, window functions, views, percentile-based customer segmentation, cohort analysis, retention analysis, data validation, and analytical interpretation and reporting.

**Course Repository:** [Luke Barousse — Intermediate SQL for Data Analytics](https://github.com/lukebarousse/Int_SQL_Data_Analytics_Course)

**Course:** [Intermediate SQL for Data Analytics](https://www.youtube.com/watch?v=QKIGsShyEsQ&list=PL_CkpxkuPiT-RJ7zBfHVWwgltEWIVwrwb&index=9)