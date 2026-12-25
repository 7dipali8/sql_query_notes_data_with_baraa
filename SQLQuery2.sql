USE MyDatabase

-- this is a database. This is how single comment in sql

/* This is a multi-line comment in sql */


SELECT * 
FROM customers

-- Retrive All order data
Select * from orders


-- when u want the particular columns from DB. Ex. retrieve each customers's name,country and score
SELECT
	first_name,
	country,
	score
FROM customers


-- Sql task: retrieve customers with a score not to 0

SELECT *
FROM customers
WHERE score !=0

-- SQL TASK : Retrieve customers from Germany
SELECT * FROM customers
where country = 'Germany'


--select first_name and country from customers table where the country is germany
select 
	first_name,
	country
from customers
where country = 'Germany'


/*
sql task : 
	Retrieve all customers and sort the results by the highest score first
 */

 SELECT * 
 FROM customers
 ORDER BY score DESC

 /*
 sql task -
	Retrieve all customers and sort the results by the lowest score first
 */
 
 SELECT * FROM customers
 ORDER BY score ASC



/*
Sql task-  
	Retrieve all customers and sort the results by the country and then by the highest score
*/

SELECT * 
FROM customers
ORDER BY country ASC,score DESC

-- COLUMN ORDER IN ORDER BY	is crucial as sorting is squential, here the fisrt columns have highest priority the data is sorted by score 
SELECT * 
	FROM customers
	ORDER BY SCORE DESC, COUNTRY ASC

/*
sql task:
	find the total score for each country
	AS(ALIAS) - shorthand name(label)  assigned to a column or table in query
	The result of GROUP BY determined by the unique values of the grouped colums
*/


SELECT country,sum(score) As total_score
	FROM customers
	GROUP BY country 


/*
sql task:
	find the total score and total number of customers for each country
*/


select country,
	sum(score)  AS total_score,
	COUNT(id) AS total_customers
	from customers
	group by country


select country, sum(score) As total_score from customers
	group by country
	having sum(score) > 800


	select country,sum(score) As total_score
	from customers
	where score > 400
	group by country
	having sum(score) > 800


/* 
find the average score for each country considering only customers with a score not equal to 0 and return only those countries with an average score greater than 430
*/

SELECT country,AVG(score) as average_score
from customers
where score != 0
group by country
having avg(score) > 430


/* DISTINCT: - remove duplicates
	Return unique list of all countries.
Don't use DISTINCT unless it's necessary;it can slow down ur query.
*/

SELECT DISTINCT
	country 
from customers 

/*
TOP: print the specific number of rows.
Retrieve only 3 customers
*/

select top 3
* from customers


/*
Retrive the Top 3 customers with the Highest Scores
*/

select top 3 * 
from customers
order by score desc

/*
Retrieve the lowest 2 customers based on the score
*/
-- if u highlight below 2 lines and execute only that line query is excuted below lines not excuted .when u want to run specific query in whole query use this

select top 2 *
from customers
order by score ASC

/*
Get the Two Most Recent Orders
*/
SELECT  top 2 * 
FROM orders
ORDER BY order_date DESC

-- so in queries we can add values from us.not selecting data from queries
SELECT 123 AS static_number

SELECT 'HelloWorld' AS static_string


SELECT
	id,
	first_name,
	'New Customer' As Customer_type
	From customers



	-- if u have multiple query in the same page u want to see the output of this specific query  just highlight(select) the query and excute 

	select * from orders

/*
DDL command - 1) create : empty table created
syntax: create table tabel_name(
		col1_name data_type constraint,
		col2_name data_type constraint,
		constraint primary_keyname primary key (col_name))
*/ 

/* 
	create a tabel called person with columns: id, person_name, birth_date and phone
*/

 CREATE TABLE person1 (
	id INT NOT NULL,
	person_name VARCHAR(50) NOT NULL,
	birth_date DATE,
	phone VARCHAR(15) NOT NULL,
	CONSTRAINT pk_person1 PRIMARY KEY (id)
	)

	
	-- write alter query in another page it will run their 
	ALTER TABLE person
	ADD email VARCHAR(20)
	select * from person

	select * from person