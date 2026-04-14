
SELECT DISTINCT
    store_id
FROM {{ ref('transactions') }}
WHERE store_id IS NOT NULL