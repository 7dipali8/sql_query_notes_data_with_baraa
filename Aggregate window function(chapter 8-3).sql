/*
WHAT ARE AGGREGATE WINDOW FUNCTION?


Aggregate function syntax:
AVG(Sales) OVER (PARTTITION BY ProductID ORDER BY Sales)

COUNT() - Returns the number of rows within a window.

COUNT(*) - counts all the rows in a table, regardless of whether any value is NULL.

count(column) - counts the number of non-null values in the column.
count(1) equals to COUNT(*).
COUNT(1) OVER (PARTITION BY Product)
OR
COUNT(*) OVER (PARTITION BY Product)


task:find the total number of orders for each product

task:find the total number of sales for each product
COUNT(sales) OVER (PARTITION BY Product)


count() - counts the number of values in a column, regardless of their data types.

1 USE case: quick summary or snapshot of the entire dataset 
2) use case: Group-wise analysis, to understand patterns within different categories.
sql task: find the total number of Orders
	find the total number of Orders for each customers
	Additionally provide details such order Id, order date

*/

SELECT
	OrderID,
	OrderDate,
	CustomerID,
	COUNT(*)  OVER() AS  TotalOrders,
	COUNT(*) OVER(PARTITION BY CustomerID) AS OrderByCustomers
FROM Sales.Orders



/*   Find the total number of customer
	find the total number of scores for the customers
     additionally provide all customers Details
*/
-- DATA Qualtity Check: Detecting number of NULLS by comparing to total number of rows.5-4 =1 , 1 NULL in scores.
SELECT 
*,
COUNT(*) OVER() AS TotalCustomers,
COUNT(1) OVER() AS TotalCustomersOne,
COUNT(Score) OVER() AS TotalScores,
COUNT(Country) OVER() AS TotalCountries
FROM Sales.Customers


/* Data Quality ISSUE - Duplicated leads to inaccuracies in analysis
COUNT() can be used to identify duplicates.
*/


/*  Check whether the table 'orders' contains any duplicate rows. 


--Divides the data by the primary key(OrderID)
Expectation: Maximum number of rows for each window(ID) = 1 anything more than 1 is duplicates.values of OrderID are unique.
#4 usecase: identify duplicates: identify duplicates rows to improve data quality.
*/


SELECT 
OrderID,
COUNT(*) OVER (PARTITION BY OrderID	) AS CheckPK
FROM Sales.Orders


SELECT *
FROM(
SELECT 
	OrderID,
	COUNT(*) OVER(PARTITION BY OrderID) AS  CheckPK
 FROM Sales.OrdersArchive
 )t WHERE CheckPK > 1

 

 /*  
 
 Count | Usecases
 1) Overall analysis
 2)category Analysis
 3)quality checks: Identify NULLs
 4)Quality Checks: Identify duplicates
 */

 /*
 SUM():Returns the sum of values within a window
 RULE: SUM() Accepts only numbers.
 */


 /* find the total sales across all orders
	and the total sales for each product
	Additionally provide details such order Id, order date*/


/* 1) usecase: overall analysis : quick summary or snapshot of the entire dataset. 
	2) usecase: Total PER Groups: Group-wise analysis, to understand patterns within different categories.

*/
	SELECT
	OrderID,
	OrderDate,
	Sales,
	ProductID,
	SUM(Sales) OVER() AS Totalsales,
	SUM(Sales) OVER(PARTITION BY ProductID) AS TotalSalesProduct
	FROM Sales.Orders

	/*  COMPARISON ANALYSIS: compare the current value and aggregated value of window function.
	
	1)part-to-whole Analysis:compare current sales to total sales
	2)compare to Extremes Analysis: compare current sales to the highest or  lowest sales
	3)compare to Average Analysis: help to evaluate whether a value is above or below the average.
	
	*/

	

	/* find the percentage contribution of each product's sales to the total sales.
		percentage contribution = (product's sales / Total sales ) * 100
	problem: dividing two integer columns produces an integer, not a decimal.
	*/

	-- 3 usecase: shows the contribution of each data point to the overall dataset.

	SELECT 
	OrderID,
	ProductID,
	Sales,
	SUM(Sales) OVER() As TotalSales,
	ROUND(CAST(Sales AS FLOAT) / SUM(Sales) OVER() * 100,2 ) As  percentageOfTotal
	FROM Sales.Orders


	/*  3) AVG():Returns the average of values within a window */




	/*Find the average sales across all orders and find the average sales for each product additionally provide details such order Id, order date */

	/*
	1) usecase' quick summary or snapshot of the entire dataset
	2)usecase: Total per Groups: Group-wise analysis, to understand patterns within different categories.	
	*/
	SELECT
		OrderID,
		OrderDate,
		Sales, 
		ProductID, 
		AVG(Sales) OVER() AS AvgSales,
		AVG(Sales) OVER(PARTITION BY ProductID) AS TotalsalesByproduct
	FROM Sales.Orders
	

/* 
Find the average scores of customers additionally provide details such CustomerID and LastName.
*/
SELECT *
FROM Sales.Customers

SELECT
	CustomerID,
	LastName,
	Score,
	COALESCE(Score,0) AS CustomerScore,
	AVG(Score) OVER () AS AvgScore,
	AVG(COALESCE(Score,0)) OVER() AS AvgScoreWithoutNull
FROM Sales.Customers


/*  Find all orders where sales are higher than the average sales across all orders.*/

-- window rule: window functions can't be used in the WHERE clause.we can use subqueries
/* 3 use case: COMPARE TO AVERAGE: helps to evaluate whether a value is above or below the average. */

SELECT 
* 
FROM(
	SELECT
		OrderID,
		ProductID,
		Sales,
		AVG(Sales) OVER() AS AvgSales
	FROM Sales.Orders
)t WHERE Sales > AvgSales


/* Aggregate WINDOW FUNCTION:

4)MIN :Returns the lowest value within a window
5)MAX : Returns the highest value within a window
*/


/*
Find the highest and lowest sales of all orders
find the highest and lowest sales for each product
Additionally provide details such order Id, order date

*/

/*  1 use case: overall analysis: quick summary or snapshot of the entire dataset.
    2) usecase: Group-wise analysis,to understand patterns within different categories.
*/

SELECT
	OrderID,
	OrderDate,
	Sales,
	ProductID,
	MAX(Sales) OVER() AS highest_sales,
	MIN(Sales) OVER() AS lowest_sales,
	MAX(Sales) OVER(PARTITION BY ProductID) AS highest_salesBYproduct,
	MIN(Sales) OVER(PARTITION BY ProductID) AS lowest_salesBYproduct
FROM Sales.Orders


/* show the employees who have the highest salaries.  */

SELECT 
* FROM(
	SELECT
	*,
	MAX(Salary) OVER() AS highestsalary
	FROM Sales.Employees
)t WHERE  Salary = highestsalary



/*Calculate the deviation of each sale from both the minimum and maximum sales amounts. */

/* 3)use case: Compate to EXTREMES: Help to evaluate how well a value is performing relative to the extremes.
DISTANCE FROM EXTREME: The lower the deviation, the closer the data point is to the extreme.
*/


SELECT 
	OrderID,
	OrderDate,
	ProductID,
	Sales,
	MAX(Sales) OVER() AS highest_sales,
	MIN(Sales) OVER() AS lowest_sales,	
	Sales - MIN(Sales) OVER() AS DeviationFromMin,
	MAX(Sales) OVER() - Sales  AS DeviationFromMax
FROM Sales.Orders


/* Analytical use case: Running & Rolling Total */
/*
calculate moving average of sales for each product over time.
calculate moving average of sales for each product over time, including only the next order.
*/
--note: over time analysis means sorting dates in ascending order.

SELECT
	OrderID,
	ProductID,
	OrderDate,
	Sales,
	AVG(Sales) OVER (PARTITION BY ProductID) AS AvgProduct,
	AVG(Sales) OVER (PARTITION BY ProductID ORDER BY OrderDate) AS MovingAvg,
	AVG(Sales) OVER (PARTITION BY ProductID ORDER BY OrderDate ROWS BETWEEN CURRENT ROW AND 1 FOLLOWING) AS RollingAvg
FROM Sales.Orders


/*
WINDOW AGGREGATION FUNCTION SUMMARY:
overall total: sum(Sales) OVER()
overview of entire data.

Total per group : sum(Sales) OVER(PARTITION BY Product)
compare categories

Running Total: sum(Sales) OVER(ORDER BY Month)
progress over time

Rolling total: sum(Sales) OVER(ORDER BY Month ROWS 2 PRECEDING)
progress over time in specific fixed window

aggregate set of values and return a single aggregate value
rules: expressions-1)number(all functions) 2) any data type - COUNT()
	   All clauses are optional

use cases: 1)overall Analysis
	2) total per groups analysis
	3) part-to-whole analysis
	4)compare analysis :1)average 2)extreme: highest / lowest
	5)identify duplicates - count()
	6)outlier detection
	7) running total
	8)rolling total
	9)moving Average

*/




