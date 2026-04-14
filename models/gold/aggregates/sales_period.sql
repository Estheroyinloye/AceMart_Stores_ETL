{{ config(materialized='view', schema='GOLD') }}

SELECT
    store_id,
    EXTRACT(HOUR FROM transaction_timestamp) AS sales_hour,
    DAYNAME(transaction_timestamp) AS day_of_week,
    COUNT(*) AS total_transactions,
    SUM(total_amount) AS total_revenue,
    CASE 
        WHEN EXTRACT(HOUR FROM transaction_timestamp) BETWEEN 6 AND 11 THEN 'Morning'
        WHEN EXTRACT(HOUR FROM transaction_timestamp) BETWEEN 12 AND 17 THEN 'Afternoon'
        WHEN EXTRACT(HOUR FROM transaction_timestamp) BETWEEN 18 AND 21 THEN 'Evening'
        ELSE 'Night'
    END AS time_category
FROM {{ ref('transactions') }}
GROUP BY store_id, sales_hour, day_of_week
ORDER BY total_revenue DESC