SELECT
  COALESCE(t.product_category_name_english, oc.product_category_name, 'unknown') AS category,
  COUNT(*) AS orders,
  ROUND(AVG(julianday(o.order_delivered_customer_date) - julianday(o.order_purchase_timestamp)), 1) AS avg_delivery_days,
  ROUND(100.0 * AVG(date(o.order_delivered_customer_date) <= date(o.order_estimated_delivery_date)), 1) AS on_time_pct
FROM orders o
JOIN (
  SELECT DISTINCT oi.order_id, p.product_category_name
  FROM order_items oi
  JOIN products p ON p.product_id = oi.product_id
) oc ON oc.order_id = o.order_id
LEFT JOIN product_category_name_translation t ON t.product_category_name = oc.product_category_name
WHERE o.order_status = 'delivered'
  AND o.order_delivered_customer_date IS NOT NULL
GROUP BY category
HAVING COUNT(*) >= 100
ORDER BY avg_delivery_days DESC;
