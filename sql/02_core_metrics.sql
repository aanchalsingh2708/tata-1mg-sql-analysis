-- Q1: October 2026 performance (orders, delivered orders, revenue, AOV)
select count(*) as total_orders,
count(*) filter(where order_status = 'Delivered') as delivered_orders,
sum(order_value) filter(where order_status = 'Delivered') as revenue,
round(avg(order_value) filter(where order_status = 'Delivered'),2) as AOV
from orders
where order_datetime >= '2026-10-01' and order_datetime < '2026-11-01'
