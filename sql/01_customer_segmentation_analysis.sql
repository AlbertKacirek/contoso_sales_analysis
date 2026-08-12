WITH customer_ltv AS (
	SELECT
		ca.customerkey,
		ca.customer_name,
		SUM(ca.total_net_revenue) AS total_customer_ltv
	FROM
		cohort_analysis ca
	GROUP BY
		ca.customerkey,
		ca.customer_name
),

ltv_percentiles AS (
	SELECT
		PERCENTILE_CONT(0.25) WITHIN GROUP (
		ORDER BY
			total_customer_ltv
		) AS percentile_25,
		PERCENTILE_CONT(0.75) WITHIN GROUP (
		ORDER BY
			total_customer_ltv
		) AS percentile_75
	FROM
		customer_ltv
),

customer_segments AS (
	SELECT
		cl.customerkey,
		cl.customer_name,
		cl.total_customer_ltv,
		CASE
			WHEN cl.total_customer_ltv >= lp.percentile_75
            THEN '3 - High-Value'
			WHEN cl.total_customer_ltv >= lp.percentile_25
            THEN '2 - Mid-Value'
			ELSE '1 - Low-Value'
		END AS customer_segment
	FROM
		customer_ltv cl
	CROSS JOIN ltv_percentiles lp
)

SELECT
	customer_segment,
	SUM(total_customer_ltv) AS total_ltv,
	AVG(total_customer_ltv) AS avg_ltv
FROM
	customer_segments AS cs
GROUP BY
	customer_segment
ORDER BY 
	customer_segment