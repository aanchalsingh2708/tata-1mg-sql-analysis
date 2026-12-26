-- order share by city 
SELECT
    COUNT(o.order_id) AS total_city_order,
    i.city_id,
    i.city_name,
    ROUND(
        COUNT(o.order_id) * 100.0 /
        NULLIF((SELECT COUNT(order_id) FROM orders), 0),
        2
    ) AS order_percentage
FROM orders o
INNER JOIN customers c
    ON o.customer_id = c.customer_id
INNER JOIN cities i
    ON c.city_id = i.city_id
GROUP BY i.city_id, i.city_name
ORDER BY total_city_order DESC
LIMIT 10;
