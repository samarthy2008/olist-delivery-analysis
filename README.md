# Olist Delivery Analysis

Analysis of ~100,000 orders from Olist, a Brazilian e-commerce marketplace (2016–2018), looking at delivery performance and its effect on customer satisfaction. Using SQL and Python

## Questions

1. **How reliable is delivery?** What share of orders arrive by the estimated delivery date, and has that improved or worsened over time?
2. **Where do delays happen?** Which customer states, seller states, and product categories have the longest delivery times?
3. **Do late deliveries hurt reviews?** How much lower are review scores for late orders, and does the score drop further the later an order arrives?

## Metrics

- **On-time rate:** share of delivered orders where `order_delivered_customer_date` is on or before `order_estimated_delivery_date`.
- **Average delivery days:** average days from `order_purchase_timestamp` to `order_delivered_customer_date`.
- **Review score by delay:** average `review_score` grouped by delay bucket (on time, 1–3 days late, 4–7 days late, 8+ days late).

## Data

[Brazilian E-Commerce Public Dataset by Olist](https://www.kaggle.com/olistbr/brazilian-ecommerce) on Kaggle. Raw files are not included in this repo. Download them and place the CSVs in `data/raw/`.

## Early findings

- **Delivered orders analyzed:** 96,470
- **On-time rate:** 93.2% of delivered orders arrived by the estimated date.
- **Average delivery time:** 12.6 days from purchase to delivery.

## Do late deliveries hurt reviews?

| Delivery | Orders | Avg review score |
|---|---|---|
| On time | 89443 | 4.29 |
| 1-3 days late | 1852 | 3.29 |
| 4-7 days late | 1748 | 2.11 |
| 8+ days late | 2781 | 1.70 |

![Average review score by delivery delay](review_by_delay.png)

Orders that arrive on time average 4.29 stars, while orders 8+ days late average 1.70.

## Where do delays happen?

![Delivery time by customer state and product category](delivery_by_location.png)

- **Slowest customer states:** RR, AP, and AM average 26.4 to 29.4 days, compared with 8.8 days in SP.
- **Seller location:** orders from sellers in MA are slowest (17.7 days), while orders from RS are fastest (11.5 days).
- **Slowest product categories:** office_furniture and fashion_shoes average 18.2 days, versus 12.5 days overall.
