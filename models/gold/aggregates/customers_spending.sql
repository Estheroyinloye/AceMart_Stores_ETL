{{ config(materialized='view', schema='GOLD') }}

SELECT
    customer_id,
    DATE_TRUNC('month', transaction_timestamp) AS month,
    DATE_TRUNC('year', transaction_timestamp) AS year,
    SUM(total_amount) AS total_spend,
    CASE
        WHEN SUM(total_amount) >= 250 THEN 'High'
        WHEN SUM(total_amount) >= 100 THEN 'Medium'
        ELSE 'Low'
    END AS customer_category
FROM {{ ref('transactions') }}
GROUP BY customer_id, month, year