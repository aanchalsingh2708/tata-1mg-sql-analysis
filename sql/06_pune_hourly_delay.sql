-- Pune express orders, average delivery time by hour of day (hour the order was placed)
-- Delivered or returned orders only (cancelled orders have no delivery time)

select count(*) as no_of_orders,extract(hour from (o.order_datetime)) as hour_of_day,round(avg(extract(epoch from o.delivered_datetime - o.order_datetime) / 60),2) as avg_delivery_time_minutes
from orders o join customers c on o.customer_id = c.customer_id join cities i on c.city_id = i.city_id
where i.city_name = 'Pune' and o.delivery_type = 'Express' and o.delivered_datetime IS NOT NULL
group by extract(hour from (order_datetime))
order by avg_delivery_time_minutes desc;
