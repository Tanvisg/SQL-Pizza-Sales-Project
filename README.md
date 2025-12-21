# SQL Pizza Sales Analysis Project

This project explores a pizza store dataset using SQL to analyze sales performance, customer ordering patterns, and product trends. It includes database setup and multiple analytical queries that answer real business questions.

---

## Project Structure

![alt text](ER_diagram.png)
- orders: order_id, date, time 
- orders_details: order_details_id ,order_id, pizza_id,quantity 
- pizzas: pizza_id, pizza_type_id, size,price 
- pizzas_types: pizza_type_id, name, category, ingredients

---

## What the Project Includes

### Database Setup
- Creation of tables: `orders`, `orders_details`, `pizzas`, `pizza_types`
- Structured schema design for analysis

### Analytical Queries Performed
- Total number of orders
- Total revenue generated
- Highest-priced pizza
- Most commonly ordered pizza size
- Top 5 pizzas by quantity
- Orders distributed by hour
- Category-wise pizza distribution
- Average pizzas ordered per day
- Top 3 pizzas by revenue
- Revenue percentage by category
- Cumulative revenue over time
- Top 3 pizzas by revenue for each category

---

## Skills Demonstrated
- SQL joins  
- Aggregations and grouping  
- Window functions  
- Ranking functions  
- Subqueries  

---

## Purpose
This project is designed to practice data analysis using SQL, build insights from raw data, and showcase analytical thinking through structured queries.
