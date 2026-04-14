{{ config(materialized='view') }}

SELECT
    transaction_id,
    transaction_timestamp,
    customer_id,
    product_id,
    store_id,
    quantity,
    unit_price,
    total_amount,
    payment_method
FROM {{ ref('transactions') }} 