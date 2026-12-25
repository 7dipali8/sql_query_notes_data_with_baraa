/* WHAT ARE RANKING WINDOW FUNCTION */
/*
INTEGER BASED RANKING: 1)ROW_RANK 2)RANK() 3)DENSE_RANK() 4)NTILE
PERCENTAGE BASE RANKING: 1) CUME_DIST() 2)PERCENT_RANK()


RANK FUNCTION SYNTAX:
	RANK() OVER (PARTITION BY ProductID ORDER BY Sales) 
	--partition by is optional and function expression in rank always empty.
*/

/*RANK WINDOW FUNCTION :
1) ROW_NUMBER() : Assign a unique number to each row. It doesn't handles ties. ex: if two rows have same value their rank is different. */


/*
Rank the orders based on their sales from highest to lowest
*/

SELECT 
OrderID,
ProductID,
Sales,
ROW_NUMBER() OVER(ORDER BY Sales DESC) AS SalesRank_Row
FROM Sales.Orders

/*
2)Rank() : Assign a rank to each row. it handles ties.If two roes have same values they share same rank.It leaves gaps in ranking.
*/

/*
Rank the orders based on their sales from highest to lowest
*/

SELECT 
OrderID,
ProductID,
Sales,
ROW_NUMBER() OVER(ORDER BY Sales DESC) AS SalesRank_Row,
RANK() OVER(ORDER BY Sales DESC) AS SalesRank_Rank
FROM Sales.Orders




/*
3)DENSE_RANK():  Assign rank to each row.it handles ties. it doesn't leaves gaps in ranking.
*/
/*
Rank the orders based on their sales from highest to lowest
*/

SELECT 
OrderID,
ProductID,
Sales,
ROW_NUMBER() OVER(ORDER BY Sales DESC) AS SalesRank_Row,
RANK() OVER(ORDER BY Sales DESC) AS SalesRank_Rank,
DENSE_RANK() OVER(ORDER BY Sales DESC) AS SalesRank_Dense
FROM Sales.Orders




/* integer based ranking comparison:

1)ROW_NUMBER(): unique rank, does not handle ties,no gaps in ranks
2)RANK(): Shared rank ,handle ties, gaps in ranks
3)RANK(): Shared rank ,handle ties, no gaps in ranks.
*/

/*

ROW_NUMBER USE CASE : 1)TOP-N ANALYSIS: Analysis the top performers to do targeted marketing.


find the top highest sales for each product.
*/


SELECT *
FROM (
SELECT
	OrderID,
	ProductID,
	Sales,
	ROW_NUMBER() OVER(PARTITION BY ProductID ORDER BY Sales DESC) AS RankByProduct
FROM Sales.Orders
)t WHERE RankByProduct = 1


/*
ROW_NUMBER USE CASE: 2) BOTTOM-N analysis: Help analysis the underperformance to manage risks and to do optimizations.focus on lowest performer.


find the lowest 2 customers based in their total sales.
step1: add Group by to the query.
step2: Add WINDOW function to the query.
Rule:columns used in Group BY and WINDOW Function must be the same.
*/

SELECT *
FROM(
SELECT
	CustomerID,
	SUM(Sales)  AS Totalsales,
	ROW_NUMBER() OVER (ORDER BY SUM(Sales))  AS RankCustomers
FROM Sales.Orders
GROUP BY CustomerID
)t WHERE RankCustomers <=2


/* 3) ROW_NUMBER use case: GENERATE unique  id's : help to assign unique identifier for each row to help paginating.
SQL TASK: Assign unique ID's to the rows of the 'orders archieve table.when we don't have PK in table.
Paginating: The process of breaking down a large data into smaller, more manageable chunks.
*/

SELECT 
ROW_NUMBER() OVER(ORDER BY OrderID,OrderDate) As UniqueID,
* 
FROM Sales.OrdersArchive



/*
ROW_NUMBER  USE CASE: 4)IDENTIFY DUPLICATES: identify and remove duplicate rows to improve data quality.
sql task: Identify duplicate rows in the table 'OrdersArchive' 
			and return a clean result without any duplicates.
tip: divide(partition) the data by the primary key of the table.
    if a rank exceeds 1, it indicates that the primary key is not unique.
*/

SELECT * FROM(
SELECT 
ROW_NUMBER() OVER(PARTITION BY  OrderID ORDER BY CreationTime DESC) As rn,
* 
FROM Sales.OrdersArchive
)t WHERE rn = 1


/*
ROW_NUMBER usecase:
1)TOP-N analysis
2)Bottom-N analysis
3)assign unique IDs
4)quality checks: Identify duplicates
*/


/*
	RANK WINDOW FUNCTION: 
	4)NTILE(n) : Divides the rows into a specified number of approximately equal groups(Buckets)
	NTILE(2) OVER(ORDER BY Sales DESC) 
	bucket size = no. of rows / no. of bucket
*/


SELECT 
	OrderID,
	Sales,
	NTILE(4) OVER (ORDER BY Sales DESC ) AS Fourbucket,
	NTILE(3) OVER (ORDER BY Sales DESC ) AS Threebucket,
	NTILE(2) OVER (ORDER BY Sales DESC ) AS Twobucket,
	NTILE(1) OVER (ORDER BY Sales DESC ) AS Onebucket
FROM Sales.Orders

/* 
NTILE USE CASE: DATA SEGMENTATION:
1)DATA ANALYST: DATA SEGMENTATION: Divides a dataset into distinct subsets based on certain criteria.


SQL TASK: segment all orders into 3 categories: high, medium and low sales.
*/


SELECT *,
CASE WHEN Buckets = 1 THEN 'High'
	 WHEN Buckets = 2 THEN 'Medium'
	 WHEN Buckets = 3 THEN 'Low'
END AS SalesSegmentations
FROM(
SELECT
	OrderID,
	Sales,
	NTILE(3) OVER(ORDER BY Sales DESC) AS Buckets
FROM Sales.Orders
)t


/* 
2)DATA ENGINEER: Equalizing load processing: 
sql task: In order to export the data, divide the orders into 2 groups.
*/

SELECT 
NTILE(4) OVER (ORDER BY  OrderID) As Buckets,
* FROM Sales.Orders


/*
PERCENTAGE-BASED RANKING: 1)CUME_DIST 2)PERCENT_RANK



1)CUME_DIST() : Cumulative Distribution calculates the distribution of data points within a window.

CUME_DIST = position no./no.of rows


 2)PERCENT_RANK(): Calculates the relative position of each row.
  PERCENT_RANK = position no. - 1/no.of rows - 1
*/

/*  
find the products that fall within the highest 40% of the prices.
*/

SELECT *,
CONCAT(DistRank * 100,'%') AS DistRankPerc,
CONCAT(PercentRank * 100,'%') AS PercRankPerc
FROM(
SELECT
	Product,
	Price,
	CUME_DIST() OVER (ORDER BY Price DESC) AS DistRank,
	PERCENT_RANK() OVER (ORDER BY Price DESC) AS PercentRank
FROM Sales.Products
)t WHERE DistRank  <= 0.4



/*
Rank window function summary:
*/


