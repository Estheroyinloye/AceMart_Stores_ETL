-- models/silver/transactions.sql
{{ config(
    materialized='table',
    schema='SILVER'
) }}

WITH cleaned_transactions AS (
    SELECT 
        transaction_id,
        customer_id,
        product_id,
        store_id,
        COALESCE(
            TRY_TO_TIMESTAMP(transaction_timestamp, 'DD/MM/YYYY HH24:MI'),
            TRY_TO_TIMESTAMP(transaction_timestamp, 'YYYY-MM-DD HH24:MI:SS')
        ) AS transaction_timestamp,
        product_name,
        category,
        CAST(quantity AS INT) AS quantity,
        CAST(unit_price AS FLOAT) AS unit_price,
        CAST(total_amount AS FLOAT) AS total_amount,
        payment_method
    FROM {{ source('bronze', 'transaction_records') }}
)

SELECT *
FROM cleaned_transactions