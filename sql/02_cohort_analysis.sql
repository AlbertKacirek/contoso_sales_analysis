SELECT
    ca.cohort_year,
    SUM(ca.order_count) AS cohort_order_count,
    SUM(ca.total_net_revenue) AS cohort_net_revenue,
    COUNT(DISTINCT ca.customerkey) AS cohort_total_customers,
    ROUND(
        SUM(ca.total_net_revenue) /
        COUNT(DISTINCT ca.customerkey),
        2
    ) AS cohort_average_customer_revenue
FROM cohort_analysis ca
GROUP BY
    ca.cohort_year
ORDER BY
    ca.cohort_year;