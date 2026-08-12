CREATE OR REPLACE VIEW public.cohort_analysis
AS WITH sales_agg AS (
         SELECT s.customerkey,
            s.orderdate,
            round(sum(s.quantity::double precision * s.netprice * s.exchangerate)::numeric, 2) AS total_net_revenue,
            count(DISTINCT s.orderkey) AS order_count
           FROM sales s
          GROUP BY s.customerkey, s.orderdate
        ), sales_with_cohort AS (
         SELECT sa.customerkey,
            sa.orderdate,
            sa.total_net_revenue,
            sa.order_count,
            min(sa.orderdate) OVER (PARTITION BY sa.customerkey) AS minimum_order_date
           FROM sales_agg sa
        )
 SELECT swc.customerkey,
    swc.orderdate,
    swc.total_net_revenue,
    swc.order_count,
    concat(TRIM(BOTH FROM c.givenname), ' ', TRIM(BOTH FROM c.surname)) AS customer_name,
    c.age,
    c.countryfull,
    swc.minimum_order_date,
    EXTRACT(year FROM swc.minimum_order_date) AS cohort_year
   FROM sales_with_cohort swc
     LEFT JOIN customer c ON swc.customerkey = c.customerkey;