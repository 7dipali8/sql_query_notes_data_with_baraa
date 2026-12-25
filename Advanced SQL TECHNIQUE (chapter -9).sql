SELECT * 
FROM Sales.Orders

SELECT 
DISTINCT TABLE_NAME
FROM INFORMATION_SCHEMA.COLUMNS

SELECT 
*
FROM INFORMATION_SCHEMA.COLUMNS

/*

SUBQUERIES: A Query inside another query.


subquery categories
*/

/*
subquery:1)result types :
1)scalar subquery: subquery returns only one single value.

*/

SELECT
AVG(Sales)
FROM Sales.Orders

/*
2)ROW subquery: returns multiple rows and single column.
*/


SELECT 
CustomerID
FROM Sales.Orders


/*
3)Table subquery: returns multiple rows and multiple columns

*/

SELECT * FROM Sales.Orders
SELECT 
	OrderID,
	OrderDate
FROM Sales.Orders


/*
Subquery in 1) FROM Clause:used as tempoaray table for the main query

subquery in FROM clause syntax:

SELECT column1,column2,...
FROM (SELECT column FROM TABLE1 WHERE condition) AS Alias
*/

/*
Find the products that have a price higher than the average price of all products.
*/
--tip: to check the intermediate results of a subquery, highlight it and execute.
--main query
SELECT
* 
FROM
	--subquery
	(SELECT 
	ProductID,
	Price,
	AVG(Price)  OVER() AVgPrice
	FROM Sales.Products)t
WHERE  Price > AvgPrice


SELECT
* FROM Sales.Products


/*
sql task:Rank customers based on their total amount of sales
*/
--Main query
SELECT
*,
RANK() OVER(ORDER BY TotalSales DESC) AS CustomerRank 
FROM
	--subquery
	(SELECT 
		CustomerID,
		SUM(Sales) AS Totalsales
	FROM Sales.Orders
	GROUP BY CustomerID)t

/*
Subquery in 2)SELECT Clause: used to aggregate data side by side with the main query's data, allowing for direct comaparison.
only scaler subquery is allowed to used inside select statment.
sql task: show that product IDs ,product names, prices, and the total number of orders.
*/


--main query
SELECT
	ProductID,
	Product,
	Price,
	--subquery
	(SELECT COUNT(*) FROM Sales.Orders) AS TotalOrders
FROM Sales.Products

/*
Subquery in 3)JOIN CLAUSE:Used to prepare the data(filtering or aggregation) before joining it with other tables.

sql task: show all customer details and find the total orders of each customers
*/


SELECT *
FROM Sales.Customers;

SELECT
customerID,
COUNT(*) AS TotalOrders
FROM Sales.Orders
GROUP BY CustomerID


--main query
SELECT 
c.*,
o.TotalOrders
FROM Sales.Customers AS c
LEFT JOIN (
	SELECT
	customerID,
	COUNT(*) AS TotalOrders
	FROM Sales.Orders
	GROUP BY CustomerID)o
ON c.CustomerID = o.CustomerID


/*
Subquery in 4) WHERE clause: used for complex filtering logic and makes query more flexible and dynamic.
Comparison operators: used to filter data by comparing two values.
Comparison operators:
= :equal ex:WHERE Sales = (SELECT AVG(Sales) FROM ORDERS)
!= or <> : not equal  ex:WHERE Sales != (SELECT AVG(Sales) FROM ORDERS)
> : Greater than ex:WHERE Sales > (SELECT AVG(Sales) FROM ORDERS)
< : less than  ex:WHERE Sales < (SELECT AVG(Sales) FROM ORDERS)
>= : Greater than or equal to  ex:WHERE Sales >= (SELECT AVG(Sales) FROM ORDERS)
<= : less than or equal to   ex:WHERE Sales <= (SELECT AVG(Sales) FROM ORDERS)


SYNTAX OF SUBQUERY IN WHERE CLAUSE IN COMPARISION OPERATORS:
SELECT column1,column2,..
FROM Table1
WHERE column = (SELECT column FROM table2 WHERE CONDITION)

rules: only scalar subqueries are allowed to be used.
*/


SELECT 
ProductID,
Price,
(SELECT AVG(Price) FROM Sales.Products) AS AvgPrice
FROM Sales.Products
WHERE Price > (SELECT AVG(Price) FROM Sales.Products) 

/*
Subquery in logical operator
IN OPERATOR: Checks whether a value matches any value from a list.


syntax OF IN OPERATOR in subquery:
in logical operator in subquery results can have multiple value than comparison operator in subquery have scaler value in result.


SELECT Column1, column2,..
FROM table1
WHERE column IN (SELECT column FROM Table2 WHERE condition)
*/

/*

SQL TASK: show the details of orders made by customers in Germany.
*/

SELECT 
*
FROM Sales.Orders
WHERE CustomerID IN 
			(SELECT 
	         CustomerID
	         FROM Sales.Customers
			 WHERE Country = 'Germany')


/*
SQL TASK: show the details of orders for customers who are not from Germany.
*/

SELECT 
*
FROM Sales.Orders
WHERE CustomerID IN 
			(SELECT 
	         CustomerID
	         FROM Sales.Customers
			 WHERE Country != 'Germany')

SELECT 
*
FROM Sales.Orders
WHERE CustomerID NOT IN 
			(SELECT 
	         CustomerID
	         FROM Sales.Customers
			 WHERE Country = 'Germany')


/*

Subquery in 2)ANY OPERATOR: checks if a value matches ANY value within a list.
          used to check if a value is true for ATLEAST one of the values in a list.

syntax of subquery in WHERE Clause in ANY/ALL operator:


SELECT Column1, cloumn2,..
FROM table1
WHERE column < ANY(select column FROM table1 WHERE condition)

*/

/*
sql task: find female employees whose salaries are greater than the salaries of any male employees.
*/


SELECT 
	EmployeeID,
	FirstName,
	Gender,
	Salary
FROM Sales.Employees
WHERE Gender = 'F'
AND Salary > ANY (SELECT Salary FROM Sales.Employees WHERE Gender = 'M')



/*
4)ALL OPERATOR: checks if a value matches ALL values within a list.

sql task: find female employees whose salaries are greter than the salaries of all male employees
*/



SELECT 
	EmployeeID,
	FirstName,
	Gender,
	Salary
FROM Sales.Employees
WHERE Gender = 'F'
AND Salary > ALL (SELECT Salary FROM Sales.Employees WHERE Gender = 'M')


/*
DEPENDENCY subquries:

1)NON-CORRELATED SUBQUERY: A subquery that can run independently from the Main query.

2)CORRELEATED SUBQUERY: A subquery that relays on values from the Main Query.
*/

/*
show all customers details and find the total orders for each customer.
*/

SELECT 
*,
(SELECT COUNT(*) FROM Sales.Orders AS o WHERE o.CustomerID = c.CustomerID) AS TotalSales
FROM Sales.Customers AS c


/*
NON-correleated subquery: 1) subquery is independent of the main query.
 2)execution: Executed once and its result is used by the main query.
 3)can be executed on its own
 4)  easy to use:easier to read
 5) performance: Executed only once leads to better performance
 6)usage: static comparisons, filtering with constants

 correleated subquery: 1) subquery is dependent of the main query.
 2)execution: Executed for each row processed by the main query. 
 3)can't be executed on its own
 4) harder to read and more complex.
  5) performance: Executed multiple times leads to bad performance
 6)usage: ROW-BY_ROW comparisons, dynamic filtering 
*/

/*
correlated subquery - EXISTS: checks if a subquery returns any rows.

syntax: correlated subquery in WHERE clause  - EXISTS operator:

SELECT column1,column2,...
FROM Table2
WHERE EXISTS (SELECT 1 FROM table2  WHERE Table1.ID = Table2.ID)
*/

-- show the details of orders made by customers in Germany.


SELECT 
*
FROM Sales.Orders AS o
WHERE EXISTS (
	SELECT 1
	FROM Sales.Customers AS c
	WHERE Country = 'Germany'
	AND o.CustomerID = c.CustomerID)


	-- show the details of orders made by customers not in Germany.


SELECT 
*
FROM Sales.Orders AS o
WHERE NOT  EXISTS (
	SELECT 1
	FROM Sales.Customers AS c
	WHERE Country = 'Germany'
	AND o.CustomerID = c.CustomerID)

-- NON-CORRELATED subquery: Independent of the main query and can be executed on its own.
-- CORRELETED subquery: depends on the main query and can't be executed on its own.

