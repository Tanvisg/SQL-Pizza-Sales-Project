# 

create database if not exists pizzaStore;

use pizzaStore;

create table orders(
order_id int not null,
order_date date not null,
order_time time not null,
primary key(order_id));

create table orders_details(
order_details_id int not null,
order_id int not null,
pizza_id text not null,
quantity int not null,
primary key(order_details_id));


-- ALTER TABLE orders_details
--   MODIFY pizza_id text not null;
  
select * from orders_details;

-- Questions!

-- Retrieve the total number of orders placed.

select count(*) as 'total orders'
FROM orders;

-- Calculate the total revenue generated from pizza sales.
-- Revenue = quantity * unit price

SELECT 
    ROUND(SUM(od.quantity * p.price), 2) AS revenue
FROM
    orders_details AS od
        JOIN
    pizzas AS p ON od.pizza_id = p.pizza_id; 
    
-- Identify the highest-priced pizza.

select pt.name as 'highest priced pizza', p.price as 'price'
from pizzas as p join pizza_types as pt 
on p.pizza_type_id = pt.pizza_type_id
order by p.price desc
limit 1;

-- Identify the most common pizza size ordered.

select p.size as 'pizza_size' , count(od.order_details_id) as 'count_of_orders'
from pizzas as p join orders_details as od
on p.pizza_id = od.pizza_id
group by pizza_size 
order by count_of_orders desc
limit 1;

-- List the top 5 most ordered pizza types along with their quantities.

SELECT pt.name, sum(od.quantity) as quantity
FROM pizzas as p join pizza_types as pt
ON p.pizza_type_id = pt.pizza_type_id
JOIN orders_details as od
ON od.pizza_id = p.pizza_id
GROUP by pt.name 
order by quantity desc
limit 5;

# Join the necessary tables to find the total quantity of each pizza category ordered.

SELECT pt.category, sum(od.quantity) as quantity
FROM pizza_types as pt JOIN pizzas as p
ON pt.pizza_type_id = p.pizza_type_id
JOIN orders_details as od 
ON od.pizza_id = p.pizza_id
GROUP BY pt.category
ORDER BY quantity desc;



























create database if not exists pizzaStore;

use pizzaStore;

create table orders(
order_id int not null,
order_date date not null,
order_time time not null,
primary key(order_id));

create table orders_details(
order_details_id int not null,
order_id int not null,
pizza_id text not null,
quantity int not null,
primary key(order_details_id));


-- ALTER TABLE orders_details
--   MODIFY pizza_id text not null;
  
select * from orders_details;

-- Questions!

-- Retrieve the total number of orders placed.

select count(*) as 'total orders'
FROM orders;

-- Calculate the total revenue generated from pizza sales.
-- Revenue = quantity * unit price

SELECT 
    ROUND(SUM(od.quantity * p.price), 2) AS revenue
FROM
    orders_details AS od
        JOIN
    pizzas AS p ON od.pizza_id = p.pizza_id; 
    
-- Identify the highest-priced pizza.

select pt.name as 'highest priced pizza', p.price as 'price'
from pizzas as p join pizza_types as pt 
on p.pizza_type_id = pt.pizza_type_id
order by p.price desc
limit 1;

-- Identify the most common pizza size ordered.

select p.size as 'pizza_size' , count(od.order_details_id) as 'count_of_orders'
from pizzas as p join orders_details as od
on p.pizza_id = od.pizza_id
group by pizza_size 
order by count_of_orders desc
limit 1;

-- List the top 5 most ordered pizza types along with their quantities.

SELECT pt.name, sum(od.quantity) as quantity
FROM pizzas as p join pizza_types as pt
ON p.pizza_type_id = pt.pizza_type_id
JOIN orders_details as od
ON od.pizza_id = p.pizza_id
GROUP by pt.name 
order by quantity desc
limit 5;

-- Determine the distribution of orders by hour of the day.

SELECT hour(order_time) as each_hour, count(order_id) as order_count
FROM orders
GROUP BY each_hour
ORDER BY each_hour;

-- Join relevant tables to find the category-wise distribution of pizzas.


SELECT category, count(name)
FROM pizza_types
GROUP BY category;

-- Group the orders by date and calculate the average number of pizzas ordered per day.


SELECT ROUND(AVG(quantity)) FROM (select o.order_date date, sum(od.quantity) quantity
FROM orders o join orders_details od
on o.order_id = od.order_id
GROUP BY date) as order_per_day;

-- Determine the top 3 most ordered pizza types based on revenue.
-- revenue = units * price

SELECT 
    pt.name AS name, ROUND(SUM(od.quantity * price)) AS revenue
FROM
    pizza_types AS pt
        JOIN
    pizzas p ON pt.pizza_type_id = p.pizza_type_id
        JOIN
    orders_details AS od ON od.pizza_id = p.pizza_id
GROUP BY name
ORDER BY revenue DESC
LIMIT 3;

-- Calculate the percentage contribution of each pizza type to total revenue.

SELECT 
    pt.category AS category,
    Round(SUM(od.quantity * p.price) / (SELECT 
            SUM(od.quantity * p.price) AS total_sales
        FROM
            orders_details od
                JOIN
            pizzas p ON od.pizza_id = p.pizza_id),2)* 100 AS revenue
FROM
    pizza_types AS pt
        JOIN
    pizzas p ON pt.pizza_type_id = p.pizza_type_id
        JOIN
    orders_details AS od ON od.pizza_id = p.pizza_id
GROUP BY category
ORDER BY revenue DESC; 

-- Analyze the cumulative revenue generated over time.
-- cumulative revenue: revenue over time, stacked up together and showed as a score board.
/*
eg:
Jan: 20k 
Feb: 20K (of Jan) + 10K (of Feb) = 30k
and so on..
*/


SELECT 
	date,
	SUM(revenue) OVER(ORDER BY date) as cum_revenue
FROM
	(SELECT 
		o.order_date date, SUM(od.quantity * p.price) AS revenue
	FROM
		orders_details AS od
			JOIN
		pizzas AS p ON od.pizza_id = p.pizza_id
			JOIN
		orders o ON o.order_id = od.order_id
	GROUP BY o.order_date) as sales_per_day;

-- Determine the top 3 most ordered pizza types based on revenue for each pizza category.


SELECT category, name, revenue
FROM (SELECT 
    name, 
    pizza_type AS category, 
    revenue,
    DENSE_RANK() OVER (PARTITION BY pizza_type ORDER BY revenue DESC) AS rating 
FROM
(
    SELECT 
        pt.category AS pizza_type, 
        pt.name, 
        ROUND(SUM(od.quantity * p.price), 2) AS revenue
    FROM pizzas p 
    JOIN pizza_types pt 
        ON p.pizza_type_id = pt.pizza_type_id
    JOIN orders_details od
        ON od.pizza_id = p.pizza_id
    GROUP BY pt.category, pt.name
) AS a) as rn
WHERE rating <= 3;









