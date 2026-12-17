-- One row per delivered order
DROP TABLE IF EXISTS order_analysis;

CREATE TABLE order_analysis AS
WITH item_totals AS (        -- summarise items: one row per order
    SELECT order_id,
           COUNT(*) AS item_count,
           COUNT(DISTINCT seller_id) AS seller_count,
           SUM(price) AS total_price,
           SUM(freight_value) AS total_freight
    FROM order_items
    GROUP BY order_id
),
first_item AS (              -- seller and product of the first item
    SELECT order_id, seller_id, product_id
    FROM order_items
    WHERE order_item_id = 1
),
payment_totals AS (
    SELECT order_id,
           SUM(payment_value) AS payment_value,
           MAX(payment_installments) AS max_installments
    FROM payments
    GROUP BY order_id
),
latest_review AS (           -- some orders have more than one review
    SELECT DISTINCT ON (order_id) order_id, review_score
    FROM reviews
    ORDER BY order_id, review_answer_timestamp DESC
)
SELECT
    o.order_id,
    o.order_purchase_timestamp,
    o.order_approved_at,
    o.order_delivered_carrier_date,
    o.order_delivered_customer_date,
    o.order_estimated_delivery_date,
    c.customer_state,
    s.seller_id,
    s.seller_state,
    COALESCE(t.product_category_name_english, 'unknown') AS category,
    i.item_count,
    i.seller_count,
    i.total_price,
    i.total_freight,
    p.payment_value,
    p.max_installments,
    o.order_delivered_customer_date::date
        - o.order_estimated_delivery_date::date AS days_vs_estimate,  -- positive = late
    CASE
        WHEN o.order_delivered_customer_date IS NULL THEN NULL
        WHEN o.order_delivered_customer_date::date
             > o.order_estimated_delivery_date::date THEN 1
        ELSE 0
    END AS is_late,
    r.review_score,
    CASE
        WHEN r.review_score IS NULL THEN NULL
        WHEN r.review_score <= 2 THEN 1
        ELSE 0
    END AS is_bad_review
FROM orders o
JOIN customers c            ON c.customer_id = o.customer_id
LEFT JOIN item_totals i     ON i.order_id = o.order_id
LEFT JOIN first_item f      ON f.order_id = o.order_id
LEFT JOIN sellers s         ON s.seller_id = f.seller_id
LEFT JOIN products pr       ON pr.product_id = f.product_id
LEFT JOIN category_translation t ON t.product_category_name = pr.product_category_name
LEFT JOIN payment_totals p  ON p.order_id = o.order_id
LEFT JOIN latest_review r   ON r.order_id = o.order_id
WHERE o.order_status = 'delivered';

-- Check: both numbers should be equal (about 96,478)
SELECT COUNT(*) AS total_rows, COUNT(DISTINCT order_id) AS unique_orders
FROM order_analysis;
