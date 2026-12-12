SELECT
  c.customer_state AS state,
  COUNT(*) AS orders,
  ROUND(AVG(julianday(o.order_delivered_customer_date) - julianday(o.order_purchase_timestamp)), 1) AS avg_delivery_days,
  ROUND(100.0 * AVG(date(o.order_delivered_customer_date) <= date(o.order_estimated_delivery_date)), 1) AS on_time_pct
FROM orders o
JOIN customers c ON c.customer_id = o.customer_id
WHERE o.order_status = 'delivered'
  AND o.order_delivered_customer_date IS NOT NULL
GROUP BY c.customer_state
ORDER BY avg_delivery_days DESC;