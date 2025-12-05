SQL Test Submission
Candidate Name: Rupesh Kumbhakar
Date: 05 Dec 2025

1. Count of purchases per month (excluding refunded purchases)
SELECT 
    DATE_FORMAT(purchase_time, '%Y-%m') AS purchase_month,
    COUNT(*) AS total_purchases
FROM transactions
WHERE refund_time IS NULL
GROUP BY DATE_FORMAT(purchase_time, '%Y-%m')
ORDER BY purchase_month;

2. Stores with at least 5 transactions in October 2020
SELECT 
    store_id,
    COUNT(*) AS total_orders
FROM transactions
WHERE purchase_time >= '2020-10-01'
  AND purchase_time <  '2020-11-01'
GROUP BY store_id
HAVING COUNT(*) >= 5;

3. Shortest interval (in minutes) from purchase to refund per store
SELECT
    store_id,
    MIN(TIMESTAMPDIFF(MINUTE, purchase_time, refund_time)) AS min_refund_interval_min
FROM transactions
WHERE refund_time IS NOT NULL
GROUP BY store_id;

4. First order gross value per store
SELECT t.*
FROM transactions t
JOIN (
    SELECT store_id, MIN(purchase_time) AS first_purchase
    FROM transactions
    GROUP BY store_id
) f ON t.store_id = f.store_id 
   AND t.purchase_time = f.first_purchase;

5. Most popular item on first purchase per buyer
WITH first_buy AS (
    SELECT 
        buyer_id,
        MIN(purchase_time) AS first_purchase
    FROM transactions
    GROUP BY buyer_id
)
SELECT i.item_name, COUNT(*) AS frequency
FROM transactions t
JOIN first_buy fb 
    ON t.buyer_id = fb.buyer_id 
   AND t.purchase_time = fb.first_purchase
JOIN items i
    ON t.item_id = i.item_id 
   AND t.store_id = i.store_id
GROUP BY i.item_name
ORDER BY frequency DESC
LIMIT 1;

6. Refund processed flag
SELECT
    *,
    CASE
        WHEN refund_time IS NOT NULL 
             AND TIMESTAMPDIFF(HOUR, purchase_time, refund_time) <= 72
        THEN 'Processed'
        ELSE 'Not Processed'
    END AS refund_flag
FROM transactions;

7. Second purchase per buyer (ignoring refunds)
WITH ranked AS (
    SELECT
        *,
        ROW_NUMBER() OVER (PARTITION BY buyer_id ORDER BY purchase_time) AS rn
    FROM transactions
    WHERE refund_time IS NULL
)
SELECT *
FROM ranked
WHERE rn = 2;

8. Second transaction time per buyer without using MIN/MAX
WITH ordered AS (
    SELECT
        buyer_id,
        purchase_time,
        ROW_NUMBER() OVER (PARTITION BY buyer_id ORDER BY purchase_time) AS rn
    FROM transactions
)
SELECT buyer_id, purchase_time AS second_purchase_time
FROM ordered
WHERE rn = 2;


