-- window function or sometime we call them analytical functions
/* 
	What & Why window 
	WINDOW  VS GROUP BY


	WINDOW FUNCTION:
	 perform calculations(e.g. aggregation) on a specific subset of data, without losing the level of details of rows.


	 GROUP BY : Simple Aggregation
	 WINDOW: Aggregations + keep details


	 GROUP BY FUNCTIONS:
	   1)AGGREGATE FUNCTION:
		1) COUNT(expr)
		2)SUM(expr)
		3)AVG(expr)
		4)MAX(expr)
		5)MIN(expr)


		WINDOW FUNCTION
			1) AGGREGATE FUNCTION:
		1)COUNT(expr)
		2)SUM(expr)
		3)AVG(expr)
		4)MAX(expr)
		5)MIN(expr)

			2)Rank Functions
		1)ROW_NUMBER()
		2)RANK()
		3)DENSE_RANK()
		4)CUME_DIST()
		5)PERCENT_RANK()
		6)NTILE(n)

			3)Value (analytics) functions 
		1)LEAD(expr,offset,default)
		2)LAG(expr,offset,default)
		3)FIRST_VALUE(expr)
		4)LAST_VALUE(expr)


		GROUP BY: Simple,use DATA Analysis
		WINDOW(): Advanced,use DATA Analysis



		- Why we need window functions?
		- Why Group by is not Enough?
		
*/


/*  Find the total sales Across all orders */

USE  SalesDB
SELECT * FROM Sales.Orders

SELECT 
SUM(Sales) AS TotalSales
FROM Sales.Orders





/*  Find the total sales for each product */

SELECT 
ProductID,
SUM(Sales) AS TotalSales
FROM Sales.Orders
GROUP BY ProductID
--HAVING SUM(Sales) > 100 

/* RESULT Granularity : The number of rows in the output is defined by the dimension(product is 4 in output get 4 rows) */

/* 
Find the total sales for each product
Additionally provide details such order Id, order date
*/
/* GROUP BY RULE : ALL columns in SELECT must be included in  GROUP BY */
/* GROUP BY LIMITs: can't do aggregations and provide details at same time.*/

/* below we have solve the details of orderID,order Date but total sales is destroyed. because we have taken the way more than stuff like orderID, OrderDate in GROUP BY that we don't need it in aggregations.we are aggregating at the order ID level.we hit the limit by GROUP BY we can't provide aggregations and proovided the additional informations.  */

SELECT 
	OrderID,
	OrderDate,
	ProductID,
	SUM(Sales) AS TotalSales
FROM Sales.Orders
GROUP BY 
	ProductID,
	OrderID,
	OrderDate


	
/* 
use window function :
Find the total sales for each product
Additionally provide details such order Id, order date
*/

/*  OVER() : tells sql this is window function using OVER after the aggregations or function tells sql we are talking about window function */

--Result Granularity: window functions returns a result for each row
-- RARTITION BY is like GROUP BY IN WINDOW FUNCTION
SELECT 
	OrderID,
	OrderDate,
	ProductID,
	SUM(Sales) OVER(PARTITION BY ProductID) AS TotalSalesByProducts
FROM Sales.Orders


/*
GROUP BY: Simple Data Analysis (Aggregations) 
WINDOW : advanced Data Analysis(aggreagations + Details */

/*
WINDOW FUNCTION SYNTAX:
	
	Window function f(x) OVER(PARTITION BY column ORDER BY col2 ROWS UNBOUNDED PRECEDING)

ex: AVG(sales) OVER(PARTITION BY category ORDER BY order_date ROWS UNBOUNDED PRECEDING)
*/


/*
find the total sales across all orders Additionally provide details such order Id, order data.
*/

SELECT
	 OrderID,
	 OrderDate,
	 SUM(Sales) OVER() AS TotalSales
FROM Sales.Orders


/*
find the total sales for each product Additionally provide details such order Id, order date.

*/
SELECT
	 OrderID,
	 OrderDate,
	 ProductID,
	 SUM(Sales) OVER(PARTITION BY ProductID) AS TotalSales
FROM Sales.Orders



/*dynamic of window function : we can  aggregation on multiple levels.
find the total sales across all orders
find the total sales for each product 
Additionally provide details such order Id, order date.

*/

/*
Flexibility of Window: Allows aggregation of data at different granularities within the same query.
*/
SELECT
	 OrderID,
	 OrderDate,
	 ProductID,
	 Sales, -- without aggregation 
	 SUM(Sales) OVER() AS TotalSales, --highest level of aggregation
	 SUM(Sales) OVER(PARTITION BY ProductID) AS TotalSalesByProducts 
FROM Sales.Orders

/*
find the total sales across all orders
find the total sales for each product 
find the total sales for each combination of product and order status
Additionally provide details such order Id, order date.
*/

SELECT
	 OrderID,
	 OrderDate,
	 ProductID,
	 OrderStatus,
	 Sales, -- without aggregation 
	 SUM(Sales) OVER() AS TotalSales, --highest level of aggregation
	 SUM(Sales) OVER(PARTITION BY ProductID) AS SalesByProducts ,
	 SUM(Sales) OVER(PARTITION BY ProductID, OrderStatus) AS SalesByProductsANDStatus
FROM Sales.Orders

/*
WINDOW FUNCTION - ORDER BY 
*/

/*
SQL TASK: Rank each order based on their sales from highest tot lowest additionally provide details such order Id, order date.
*/
-- default sorting : As default ORDER BY sorts the data in ascending order 'ASC' (from lowest to highest)

SELECT 
OrderID,
OrderDate,
Sales,
RANK() OVER(ORDER BY Sales DESC ) AS salesOrderHightoLow

FROM Sales.Orders


SELECT 
OrderID,
OrderDate,
Sales,
RANK() OVER(ORDER BY Sales) AS salesOrderHightoLow

FROM Sales.Orders



/*  WINDOW FRAME : Defines a subset of rows within each window that is relevant for the calculation.
Ex: AVG(sales) OVER (PARTITION BY Category ORDER BY OrderDate 
    ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING)

	ROWS -> FRAME types -->1)ROWS 2)RANGE 
	CURRENT ROW -> Frame Boundary (lower value) ---> 1)CURRENT ROW  2) N PRECEDING -> N :number 3) UNBOUNDED PRECEDING 
	UNBOUNDED FOLLOWING -> Frame boundary (higher value) --> 1)CURRENT ROW  2) N FOLLOWING 3) UNBOUNDED FOLLOWING


	RULES: Frame clause can only be used together with order by clause
		  Lower value must be BEFORE the higher value

ex: N - FOLLOWING: n-th row after the current row
	 SUM(Sales)
	 OVER (ORDER BY Month
	 ROWS BETWEEN CURRENT ROW AND 2 FOLLOWING)



	 ex: UNBOUNDED FOLLOWING: The last possible row within a window.
	 SUM(Sales)
	 OVER (ORDER BY Month
	 ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING)

	  ex: N-PRECEDING : The n-th row before the current row.
	 SUM(Sales)
	 OVER (ORDER BY Month
	 ROWS BETWEEN 1 PRECEDING AND CURRERNT ROW)

	  ex: UNBOUNDED-PRECEDING : The first possible row within a window
	 SUM(Sales)
	 OVER (ORDER BY Month
	 ROWS BETWEEN UNBOUNDED PRECEDING AND CURRERNT ROW)

	 ex:ROWS BETWEEN 1 PRECEDING AND 1 FOLLOWING
	 ex: not using curent row
	 SUM(Sales)
	 OVER (ORDER BY Month
	 ROWS BETWEEN 1 PRECEDING AND 1 FOLLOWING)

	 ex: ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING
	 results same for all rows.

	 SUM(Sales)
	 OVER (ORDER BY Month
	 ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING)

*/

SELECT
OrderID,
OrderDate,
OrderStatus,
Sales,
SUM(Sales) OVER (PARTITION BY OrderStatus ORDER BY OrderDate 
ROWS BETWEEN CURRENT ROW AND 2 FOLLOWING) AS TotalSales
FROM Sales.Orders

/*it only work with preceding 
COMPACT FRAME: for only PRECEDING, the CURRENT ROW can be skippped
NORMAL FORM: ROWS BETWEEN CURRENT ROW AND 2 PRECEDING
SHORT FORM: ROWS 2 PRECEDING
*/


SELECT
OrderID,
OrderDate,
OrderStatus,
Sales,
SUM(Sales) OVER (PARTITION BY OrderStatus ORDER BY OrderDate 
ROWS BETWEEN 2 PRECEDING AND CURRENT ROW)  AS TotalSales
FROM Sales.Orders


--short form
SELECT
OrderID,
OrderDate,
OrderStatus,
Sales,
SUM(Sales) OVER (PARTITION BY OrderStatus ORDER BY OrderDate 
ROWS 2 PRECEDING )  AS TotalSales
FROM Sales.Orders


/*  DEFAULT FRAME: SQL uses Default Frame, if ORDER BY is used without FRAME.below frame is executed by default.
ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
Note: ORDER BY always uses a FRAME 
*/

SELECT
OrderID,
OrderDate,
OrderStatus,
Sales,
SUM(Sales) OVER (PARTITION BY OrderStatus ORDER BY OrderDate)  AS TotalSales
FROM Sales.Orders

--same output get as above 
SELECT
OrderID,
OrderDate,
OrderStatus,
Sales,
SUM(Sales) OVER (PARTITION BY OrderStatus ORDER BY OrderDate
ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW)  AS TotalSales
FROM Sales.Orders

--short form

SELECT
OrderID,
OrderDate,
OrderStatus,
Sales,
SUM(Sales) OVER (PARTITION BY OrderStatus ORDER BY OrderDate
ROWS UNBOUNDED PRECEDING )  AS TotalSales
FROM Sales.Orders


/*

WINDOW FUNCTIONS : 4x RULES
Window functions can be used only in SELECT and ORDER BY clauses.
WINDOW functions can't be used to filter data.
*/


SELECT 
	OrderID,
	OrderDate,
	OrderStatus,
	Sales,
	SUM(Sales) OVER (PARTITION BY OrderStatus) AS totalSales
FROM Sales.Orders
ORDER BY SUM(Sales) OVER (PARTITION BY OrderStatus) DESC


/*RULE 2: NESTING Window function is not allowed */


SELECT 
	OrderID,
	OrderDate,
	OrderStatus,
	Sales,
	SUM(SUM(Sales) OVER (PARTITION BY OrderStatus)) OVER (PARTITION BY OrderStatus) AS totalSales
FROM Sales.Orders

/*
RULE 3: sql execute window function after  WHERE clause.

*/

/* find the total sales for each order status, only for two products 101 and 102 */



SELECT 
	OrderID,
	OrderDate,
	OrderStatus,
	Sales,
	SUM(Sales) OVER (PARTITION BY OrderStatus) AS totalSales
FROM Sales.Orders
WHERE ProductID IN (101,102)


/*
RULE 4: window function can be used together with GROUP BY in the same query, only if the same columns are used.
*/

/* sql task:
Rank customers based on their total sales
--step1:add group by to the query 
	step2:add window function to the query
*/


SELECT 
	CustomerID,
	SUM(Sales) AS TotalSales,
	RANK() OVER(ORDER BY SUM(Sales) DESC) AS RankCustomers
FROM Sales.Orders
GROUP BY CustomerID
	

/* window function summary:* 


sql window function: perform calculations on subset of data without losing details.

WINDOW VS GROUP By

WINDOW is more powerful & dynamic than GROUP BY
data analysis -> advanced ->window
              -> simple -> group by
use group + window in same query,only if same column used.
step 1- group by , step2)window function  in the same query



components: window function + window definition OVER 
window definition(divide data -partition by, sorting data - order by,define subset ->frame)

rules: nesting is not allowed !
window can be used only in SELECT and ORDER BY
sql executes window AFTER filtering datad using WHERE


*/