--cancellation rate by payment mode (COD vs UPI vs Card vs Wallet), all orders Jan 2025 - Oct 2026
select payment_mode,
count(*) as total_orders,
count(*) filter(where order_status = 'Cancelled') as cancelled_orders,
round((count(*) filter(where order_status = 'Cancelled')) * 100.0 / count(*), 2) as cancelled_percent
from orders
group by payment_mode
order by cancelled_percent desc;
