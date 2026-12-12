SELECT
  s.seller_state AS state,
  COUNT(*) AS orders,
  ROUND(AVG(julianday(o.order_delivered_customer_date) - julianday(o.order_purchase_timestamp)), 1) AS avg_delivery_days,
  ROUND(100.0 * AVG(date(o.order_delivered_customer_date) <= date(o.order_estimated_delivery_date)), 1) AS on_time_pct
FROM orders o
JOIN (SELECT DISTINCT order_id, seller_id FROM order_items) oi ON oi.order_id = o.order_id
JOIN sellers s ON s.seller_id = oi.seller_id
WHERE o.order_status = 'delivered'
  AND o.order_delivered_customer_date IS NOT NULL
GROUP BY s.seller_state
HAVING COUNT(*) >= 50
ORDER BY avg_delivery_days DESC;
