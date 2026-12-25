
/*

JOINS:
1)NO join: returns data from tables without combining them.
*/
/*
Retrieve all data from customers and orders in two different results
*/

SELECT *
FROM customers;

SELECT *
FROM orders;


/*
2)INNER JOIN:Returns only matching rows from both tables.
*/
/*
	SQL TASK:
	Get all customers along with their orders, but only for customers who have palced order
*/

SELECT * 
FROM customers
INNER JOIN orders
ON customers.id=orders.customer_id

/* selecting particular coulmn in output and define which columns come from what tables*/


SELECT 
	customers.id,
	customers.first_name,
	orders.order_id,
	orders.sales
FROM customers
INNER JOIN orders
ON customers.id = orders.customer_id

/* sometimes table name is very long we create Alias(rename table with short name) for table name*/

SELECT
	c.id,
	c.first_name,
	o.order_id,
	o.sales
FROM customers AS c
INNER JOIN orders AS o
ON c.id = o.customer_id

/*order of table does not matter in inner join */


SELECT
	c.id,
	c.first_name,
	o.order_id,
	o.sales
FROM orders AS o
INNER JOIN customers AS c
ON c.id = o.customer_id

/*
3)LEFT JOIN: Returns  All rows from left and only matching from right
The order of table is very important.
*/

/*
	Get all customers along with their orders, including those without orders.
*/

SELECT 
	c.id,
	c.first_name,
	o.order_id,
	o.sales
FROM customers As c
LEFT JOIN orders AS o
ON c.id = o.customer_id


/*
4)RIGHT JOIN: Returns all rows from right and only matching from left.
The order of table is very important.
*/

/*
	SQL TASK: Get all customers along with their orders, including orders without matching customers
*/

SELECT 
	c.id,
	c.first_name,
	o.order_id,
	o.sales
FROM customers AS c
RIGHT JOIN orders AS o
ON c.id = o.customer_id


/*
	 SQL TASK: Get all customers along with their orders, including orders without matching customers(USING LEFT JOIN)
*/


/* Doing the same task using left join: here switch the join type from right to left and change the order of the table from B to A.*/




SELECT 
	c.id,
	c.first_name,
	o.order_id,
	o.sales
FROM orders AS o
LEFT JOIN customers AS c
ON c.id = o.customer_id


/*
5) FULL JOIN: Returns all rows from both tables.
SQL task:
	Get all customers and all orders, even if there's no match
*/

SELECT 
	c.id,
	c.first_name,
	o.order_id,
	o.sales
FROM customers AS c
FULL JOIN orders AS o
ON c.id = o.customer_id



/*Advanced JOIN Types:
1)LEFT ANTI JOIN 2)RIGHT ANTI JOIN 3)FULL ANTI JOIN 4)CROSS JOIN

1)LEFT ANTI JOIN: Returns row from left and that has No Match in Right.

	SQL TASK: Get all customers who haven't place any order
*/

SELECT *
FROM customers AS c
LEFT JOIN orders AS o
ON c.id = o.customer_id
WHERE o.customer_id IS NULL


/*
2)RIGHT ANTI JOIN: Returns Rows from right that has NO Match in left

SQL task: Get all orders without matching customers
*/

SELECT *
FROM customers As c
RIGHT JOIN orders As o
ON c.id = o.customer_id
WHERE c.id IS NULL

/*  DO the same task using left join
SQL task: Get all orders without matching customers(using LEFT JOIN)
*/


SELECT *
FROM orders As o
LEFT JOIN customers As c
ON c.id = o.customer_id
WHERE c.id IS NULL



/*
3)FULL ANTI JOIN: Returns only rows that don't match in either tables
*/

SELECT *
FROM customers
FULL JOIN orders
ON customers.id = orders.customer_id
WHERE customers.id IS NULL
OR orders.customer_id IS NULL 

/*
Get all customers along with their orders, but only for customers who have placed an order without using INNER JOIN
*/

SELECT * 
FROM customers AS c
LEFT JOIN orders AS o
ON c.id = o.customer_id
WHERE o.customer_id IS NOT NULL



/*
4)CROSS JOIN: Combine Every Row from left table with Every Row from right table .
	ALL possible combinations - cartersian JOIN.

	SQL TASK: Generate all possible combinations of customers and orders
*/

SELECT *
FROM customers
CROSS JOIN orders