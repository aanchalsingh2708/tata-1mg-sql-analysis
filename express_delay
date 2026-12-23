-- Express delivery delays: % of express orders over 60 min by city
-- Cancelled orders excluded (never delivered); returned orders included

select count(o.order_id) as express_order_count,
i.city_name,
round(count(*) filter(where delivered_datetime - order_datetime > interval '1 hour') * 100.0 / count(*),2) as delayed_order_percentage
from orders o join customers c on o.customer_id = c.customer_id join cities i on c.city_id = i.city_id
where i.has_express = 1 
and delivery_type = 'Express'
AND o.delivered_datetime IS NOT NULL
group by i.city_name
order by delayed_order_percentage desc;
