
-- Calculate the percentage contribution of each pizza type to total revenue.

select pizza_types.category , (sum(orders_details.quantity*pizzas.price)/ 
(select ROUND(SUM(orders_details.quantity * pizzas.price),2) AS Total_sales 
FROM orders_details JOIN pizzas 
ON pizzas.pizza_id = orders_details.pizza_id))*100 as revenue
from pizza_types join pizzas
on pizza_types.pizza_type_id=pizzas.pizza_type_id
join orders_details 
on orders_details.pizza_id=pizzas.pizza_id
group by pizza_types.category
order by revenue desc;