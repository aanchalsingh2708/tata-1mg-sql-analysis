-- Fever & Cold sales, Sep-Oct 2026 vs Sep-Oct 2025, by region, with YoY growth %
-- Sales = quantity * unit_price; fulfilled items on delivered orders only

with sales_total as (
    select i.region,
           sum(oi.quantity * oi.unit_price) filter (where o.order_datetime >= '2025-09-01' and o.order_datetime < '2025-11-01') as sales_2025,
           sum(oi.quantity * oi.unit_price) filter (where o.order_datetime >= '2026-09-01' and o.order_datetime < '2026-11-01') as sales_2026
    from products p
    join order_items oi on p.product_id = oi.product_id
    join orders o on oi.order_id = o.order_id
    join customers c on c.customer_id = o.customer_id
    join cities i on c.city_id = i.city_id
    where p.category = 'Fever & Cold'
      and oi.item_status = 'Fulfilled'
      and o.order_status = 'Delivered'
      and ((o.order_datetime >= '2025-09-01' and o.order_datetime < '2025-11-01')
        or (o.order_datetime >= '2026-09-01' and o.order_datetime < '2026-11-01'))
    group by i.region
)
select region, sales_2025, sales_2026,
       round(((sales_2026 - sales_2025) * 100.0) / nullif(sales_2025, 0), 2) as yoy_percentage
from sales_total
order by yoy_percentage desc;
