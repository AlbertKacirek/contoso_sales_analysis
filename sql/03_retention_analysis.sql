WITH customer_last_purchase AS (
    SELECT
        customerkey,
        customer_name,
        orderdate,
        cohort_year,
        ROW_NUMBER() OVER (
            PARTITION BY customerkey
            ORDER BY orderdate DESC
        ) AS rn,
        minimum_order_date
    FROM cohort_analysis
),
churned_customers AS(
SELECT
    customerkey,
    customer_name,
    orderdate AS last_purchase_date,
    CASE
        WHEN orderdate < '2024-04-20'::date - INTERVAL '6 months'
            THEN 'Churned'
        ELSE 'Active'
    END AS customer_status,
    cohort_year
FROM customer_last_purchase
WHERE rn = 1
  AND minimum_order_date < '2024-04-20'::date - INTERVAL '6 months')

  
SELECT
	customer_status,
	cohort_year,
	COUNT(customerkey) AS customer_count,
	SUM(COUNT(customerkey)) OVER(PARTITION BY cohort_year) AS total_customer_count,
	ROUND(COUNT(customerkey) / (SUM(COUNT(customerkey)) OVER(PARTITION BY cohort_year)) * 100, 2) AS customer_percentage
FROM
	churned_customers
GROUP BY
	customer_status,
	cohort_year
ORDER BY
	cohort_year