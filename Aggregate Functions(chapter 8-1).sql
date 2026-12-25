--Find the total number of orders

USE MyDatabase
SELECT * FROM orders

SELECT 
COUNT(*) AS total_num_orders
FROM orders




--find the total sales of all orders

SELECT 
SUM(sales) AS total_sales
From orders


-- Find the average sales of all orders
SELECT 
AVG(sales) AS avg_sales
From orders


/*
SQL TASK : find the highest sales of all orders
*/


SELECT 
MAX(sales) AS highest_sales
From orders


/*
SQL TASK : find the lowest sales of all orders
*/


SELECT 
MIN(sales) AS lowest_sales
From orders




SELECT 
customer_id,
COUNT(*) AS total_num_orders,
SUM(sales) AS total_sales,
AVG(sales) AS avg_sales,
MAX(sales) AS highest_sales,
MIN(sales) AS lowest_sales
FROM orders
GROUP BY customer_id


/*
Analyze the scores in customers table
*/

