
-- Determine the distribution of orders by hour of the day.

select hour(order_time) as timehour, count(order_id) from orders
group by timehour;