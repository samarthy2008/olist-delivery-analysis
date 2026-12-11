WITH review_per_order AS (
  SELECT order_id, AVG(review_score) AS review_score
  FROM order_reviews
  GROUP BY order_id
),
delivered AS (
  SELECT
    order_id,
    julianday(date(order_delivered_customer_date)) - julianday(date(order_estimated_delivery_date)) AS days_late
  FROM orders
  WHERE order_status = 'delivered'
    AND order_delivered_customer_date IS NOT NULL
)
SELECT
  CASE
    WHEN d.days_late <= 0 THEN '1. On time'
    WHEN d.days_late <= 3 THEN '2. 1-3 days late'
    WHEN d.days_late <= 7 THEN '3. 4-7 days late'
    ELSE '4. 8+ days late'
  END AS delay_bucket,
  COUNT(*) AS orders,
  ROUND(AVG(r.review_score), 2) AS avg_review_score
FROM delivered d
JOIN review_per_order r ON r.order_id = d.order_id
GROUP BY delay_bucket
ORDER BY delay_bucket;
