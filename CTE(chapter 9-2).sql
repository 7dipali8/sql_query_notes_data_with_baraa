/*
CTE - Common table expression : Temporary, named result set(virtual table),that can be used multiple times within your query to simplify and organize complex query.
When to use - why CTE ?
1)Readability 2)Modularity 3)Reusability

syntax CTE standalone:
	WITH (CTE-Name) AS
	(
	SELECT ..
	FROM ..
	WHERE ..
	)
	--main query
	select ..
	FROM CTE-Name
	WHERE
*/

/*
CTE TYPES: 1)None - Recurssive :a)standalone CTE b) Nested CTE
		   2)Recursive CTE
*/

/*
a)standalone CTE: Define and used independently. Runs independently a it's self-contained and doesn't rely on other CTEs or queries.
*/

/*
step1: Find the total sales per customer
*/
 
-- step1: Find the total sales per customer
WITH CTE_Total_Sales AS
(
SELECT
		CustomerID,
		SUM(Sales) AS TotalSales
FROM Sales.Orders
GROUP BY CustomerID

)

-- main query

SELECT
c.CustomerID,
c.FirstName,
c.LastName,
cts.TotalSales
FROM Sales.Customers AS c
LEFT JOIN CTE_Total_Sales AS cts
ON  cts.CustomerID = c.CustomerID 
ORDER BY CustomerID

-- CTE-rule: You cannot use ORDER BY directly within the CTE.you can use order by in main query


/*
Multiple Standalone CTE syntax:


WITH (CTE-Name1) AS
	(
	SELECT ..
	FROM ..
	WHERE ..
	)
	, CTE-Name2 AS
	(
		SELECT ..
		FROM ..
		WHERE ..
	)
	
	--main query
	select 
	FROM CTE-Name1
	JOIN CTE-Name2
	WHERE ...
*/

-- step1: Find the total sales per customer
WITH CTE_Total_Sales AS
(
SELECT
		CustomerID,
		SUM(Sales) AS TotalSales
FROM Sales.Orders
GROUP BY CustomerID
)
--step 2: find the last order date for each customer
, CTE_Last_Order AS
(
SELECT
	CustomerID,
	MAX(OrderDate) AS Last_order
FROM Sales.Orders
GROUP BY CustomerID
)

-- main query

SELECT
c.CustomerID,
c.FirstName,
c.LastName,
cts.TotalSales,
clo.Last_Order
FROM Sales.Customers AS c
LEFT JOIN CTE_Total_Sales AS cts
ON  cts.CustomerID = c.CustomerID 
LEFT JOIN CTE_Last_Order AS clo
ON clo.CustomerID = c.CustomerID


/*
b) Nested CTE: CTE inside another CTE . A nested CTE uses the result of another CTE, so it can't run independently.

syntax of Nested CTE:


WITH (CTE-Name1) AS
	(
	SELECT ..
	FROM ..
	WHERE ..
	)
	, CTE-Name2 AS
	(
		SELECT ..
		FROM CTE-Name1
		WHERE ..
	)
	
	--main query
	select 
	FROM CTE-Name2
	JOIN CTE-Name1 -- main query can use cte1 and cte2
	WHERE ...
*/


/*
SQL TASK:RANK customer based on total sales per customer.
*/



-- step1: Find the total sales per customer
WITH CTE_Total_Sales AS
(
SELECT
		CustomerID,
		SUM(Sales) AS TotalSales
FROM Sales.Orders
GROUP BY CustomerID
)
--step 2: find the last order date for each customer
, CTE_Last_Order AS
(
SELECT
	CustomerID,
	MAX(OrderDate) AS Last_order
FROM Sales.Orders
GROUP BY CustomerID
)

-- step 3 :RANK customer based on total sales per customer
, CTE_Cutomer_Rank AS
(
SELECT 
CustomerID,
TotalSales,
RANK() OVER (ORDER BY TotalSales DESC) AS CustomerRank
From CTE_Total_Sales
)

-- step 4:Segment customers based on their total sales (Nested CTE)
, CTE_Customer_Segments AS
(
SELECT 
CustomerID,
TotalSales,
CASE WHEN TotalSales > 100 THEN 'High'
	WHEN TotalSales > 80 THEN 'Medium'
	ELSE 'Low'
END CustomerSegments
FROM CTE_Total_Sales
)
-- main query 
SELECT
c.CustomerID,
c.FirstName,
c.LastName,
cts.TotalSales,
clo.Last_Order,
ccr.CustomerRank,
ccs.CustomerSegments
FROM Sales.Customers AS c
LEFT JOIN CTE_Total_Sales AS cts
ON  cts.CustomerID = c.CustomerID 
LEFT JOIN CTE_Last_Order AS clo
ON clo.CustomerID = c.CustomerID 
LEFT JOIN CTE_Cutomer_Rank AS ccr
ON ccr.CustomerID = c.CustomerID
LEFT JOIN CTE_Customer_Segments AS  ccs
ON ccs.CustomerID = c.CustomerID


/*
CTE Practices:
Best practice:Rethink and refactor your CTEs before starting a new one.
Don't use more than 5 CTEs in one query; otherwise your code will be hard to understand and maintain.*/

/*
Non-Recursive CTE: It is exectued only once without any repetition.
Recursive CTE: Self-referencing query tha repeatedly processes data until a specific condition is met.
*/

/* Generate a sequence of numbers from 1 to 20. */


WITH Series AS(
	

	SELECT 
	1 AS MyNumber
	UNION ALL
	--Recursive Query
	SELECT
	MyNumber + 1
	FROM Series
	WHERE MyNumber < 1000
)

-- Main query
SELECT *
FROM Series
OPTION (MAXRECURSION 5000) -- it control how many recursion are allowed in query.



/*
SQL TASK: Show the employee hierarchy by displaying each employee's level within the organization.
*/

WITH CTE_Emp_Hierarchy AS
(
	-- Anchor query
	SELECT
		EmployeeID,
		FirstName,
		ManagerID,
		1 AS Level
	FROM Sales.Employees
	WHERE ManagerID IS NULL
	UNION ALL
	-- Recursive query
	SELECT
		e.EmployeeID,
		e.FirstName,
		e.ManagerID,
		Level + 1
	FROM Sales.Employees AS e
	INNER JOIN CTE_Emp_Hierarchy ceh
	ON e.ManagerID = ceh.EmployeeID
)

-- main query
SELECT *
FROM CTE_Emp_Hierarchy


/*
CTE SUMMARY:
common Table Expression(CTE) is temporary , named result set that can be used multiple times within the query.
Advantages:
1)Readability:Breaks down complex queries into smaller pieces.
2)Modularity:Pieces are easy to manage, develop and self-contained.
3)Reusability: Reduce Redundancy in query
4)Recursive:Iterations and Looping in sql.

Result of CTE is like table but can't be used from multiple Queries.
*/