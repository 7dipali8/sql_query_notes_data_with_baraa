/*
WHAT ARE VALUE WINDOW  FUNCTION

VALUE WINDOW FUNCTION:

1)LEAD():Access a value from the next row within a window

2)LAG(): Access a value from the previous row within a window.

SYNTAX OF LEAD AND LAG 

LEAD(expr,offset,default) OVER(ORDER BY OrderDate)
ex:LEAD(Sales,2,10) OVER(PARTITION BY ProductID ORDER BY OrderDate)
sales:expression is required (any data type) 
2:offset(optional) number of rows forward(LEAD function) or backward(LAG function) from current row  default = 1
10:Default value(optional) Returns value if next/previous row is not available. Default = NULL
PARTITION BY clause is optional.
ORDER BY clause: Required
*/

/*
LEAD/LAG use case
(MoM) Mopnth-over-Month Analysis

TIME SERIES ANALYSIS: The process of analyzing the data to understand patterns,trends, and behaviors over time.
1)Year-over-Year(YoY): Analyze the overall growth or decline of the business's performance over time.
2)Month-over-Month(MoM) : Analyze short-term trends and discover patterns in seasonality

sql task: Analyze the month-over-month(MoM) performance by finding the percentage change in sales between the current and previous month.
Step1: MONTH():extracts and returns the month from a given date
*/

SELECT 
*,
CurrentMonthSales - PreviousMonthSales AS MoM_change,
ROUND(CAST((CurrentMonthSales - PreviousMonthSales) AS FLOAT)/ PreviousMonthSales * 100 ,1) AS MoM_Perc

FROM (
SELECT
	MONTH(OrderDate) AS OrderMonth,
	SUM(Sales) AS CurrentMonthSales,
	LAG(SUM(Sales)) OVER(ORDER BY MONTH(OrderDate))  AS PreviousMonthSales
FROM Sales.Orders
GROUP BY MONTH(OrderDate)
)t


/*
LEAD AND LAG use case - customer retention analysis
Measure customer's behavior and loyalty to help businesses build strong relationships with customers.


SQL TASK: analyze customer loyalty by ranking cusotmers based on the average number of days between orders. */
-- DATEDIFF(): calculates the difference between two date values.
-- COALESCE(): replaces NULLs by returning the first non-nullvalue from a list.
SELECT 
CustomerID,
AVG(DaysUntilNextOrder) AS AvgDays,
RANK() OVER(ORDER BY COALESCE(AVG(DaysuntilNextOrder),99999)) AS RankAvg
FROM(
	SELECT
		OrderID,
		CustomerID,
		OrderDate AS currentOrder,
		LEAD(OrderDate) OVER(PARTITION BY CustomerID ORDER BY OrderDate) AS NextOrder,
		DATEDIFF(day,OrderDate,LEAD(OrderDate) OVER(PARTITION BY CustomerID ORDER BY OrderDate)) AS DaysUntilNextOrder
	FROM Sales.Orders
)t
GROUP BY CustomerID

/*
3) FIRST_VALUE() - Access a value from the first row within a window.


FIRST_VALUE(Sales) OVER(ORDER BY Month)  
here default frame is used: 
RANGE BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW butin last function this frame is not used.because output get like sales 

4)LAST_VALUE() - Access a value form the last row within a window.
LAST_VALUE(Sales) OVER(ORDER BY Month ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING)  

use case: compare to Extremes: how well a value is perfoming relative to the extremes
*/

/* 
SQL TASK: Find the lowest and highest sales for each product.
		find the difference in sales between the  current and lowest sales.
*/

SELECT
	OrderID,
	ProductID,
    Sales,
	FIRST_VALUE(Sales) OVER(PARTITION BY ProductID ORDER BY Sales )  AS LowestSales,
	LAST_VALUE(Sales) OVER(PARTITION BY ProductID ORDER BY Sales ROWS BETWEEN CURRENT ROW  AND UNBOUNDED FOLLOWING )  AS HighestSales,
	FIRST_VALUE(Sales) OVER(PARTITION BY ProductID ORDER BY Sales DESC )  AS HighestSales2,
	--MIN(Sales) OVER(PARTITION BY ProductID ORDER BY Sales )  AS LowestSales2,
	--MAX(Sales) OVER(PARTITION BY ProductID ORDER BY Sales )  AS HighestSales3
	Sales - FIRST_VALUE(Sales) OVER(PARTITION BY ProductID ORDER BY Sales ) AS  SalesDifftolowest
FROM Sales.Orders


/*
WINDOW VALUE  (analytical) FUNCTION:  Allow Access specific value from another Row.
Types: 1)Previou value- LAG()
	   2)Next value - LEAD()
	   3)First Value - FIRST_VALUE()
	   4)Last value - LAST_VALUE()

RULES: 1)Expression - any data type
       2)ORDER BY - required
	   3)Frame -optional
USE CASES:1)Time series analysis : MoM + YoY
		2) Time gaps analysis: customer Retention
		3)Comparison analysis:Extreme:highest,lowest
*/