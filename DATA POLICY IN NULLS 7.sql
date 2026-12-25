
WITH Orders AS (
SELECT 1 Id, 'A' Category UNION
SELECT 2, NULL UNION
SELECT 3, '' UNION
SELECT 4, '  '
)
SELECT 
*,
TRIM(Category)  AS Policy1,
NULLIF(TRIM(Category),'') AS Policy2,
COALESCE(NULLIF(TRIM(Category),'') , 'unknown') AS Policy3
FROM Orders


/*
NULL FUNCTION SUMMARY
1) NULL special markers means missing value
2) using nulls can optimize storage and performance


when to use null function:

1) convert NULL to value - use -> COALESCE | ISNULL
2) convert value to NULL - use -> NULLIF
3) IS NULL | IS NOT NULL --> TRUE,FALSE

USE cases OF NULL:
1) Handle NULLS - Data aggregation
2) Handle NULLS - Mathematical operations
3)Handle NULLS - joining tables
4)Handle NULLS - sorting data
5) Finding unmatched data - left anti join
6) data policies - nulls, default value
*/


/*

Chapter 7 -5 ROW level function
5) CASE STATEMENT:
Evaluates a list of conditions and returns a value when the first condition is met.

syntax:

CASE
	WHEN CONDITION1 THEN RESULT1
	WHEN CONDITION2 THEN RESULT2
	...

	ELSE RESULT
END
*/

/*
CASE STATEMENT - HOW IT WORKS 


SQL execution stops once the first condition is met


CASE
	WHEN Sales > 50 THEN 'High'
	WHEN Sales > 20 THEN 'Medium'
	ELSE 'Low'
END
*/

/*
#1 USE CASES - CATEGORIZING DATA

Group the data into different categories based on certain conditions.
*/

/*
SQL TASK: create a report showing the total sales for each of the following categories:
	- High: If the sales higher than 50
	- Medium: If the sales between 20 and 50
	- Low: If the sales equal or lower than 20
sort the result from highest sales to lowest
*/

SELECT
Category,
SUM(Sales) AS total_sales
	FROM(
	SELECT
	OrderID,
	Sales,
	CASE
		WHEN Sales > 50 THEN 'High'
		WHEN Sales > 20 THEN 'Medium'
		ELSE 'Low'
    END AS Category
    FROM Sales.Orders
)t 
GROUP BY Category
ORDER BY total_sales DESC


/*  SELECT
OrderID,
Sales,
CASE
	WHEN Sales > 50 THEN 'High'
	WHEN Sales > 20 THEN 'Medium'
	ELSE 'Low'
END AS Category
FROM Sales.Orders */

/*  CASE STATEMENT - Rules :
The data type of the results must be matching */


/*
2) use case - MAPPING values:
Transform the values from one form to another
*/

/*
Retrieve employees details with gender displayed as full text
*/

SELECT 
EmployeeID,
FirstName,
LastName,
Gender,
CASE
	WHEN Gender = 'M' THEN 'MALE'
	WHEN Gender = 'F' THEN 'FEMALE'
	ELSE 'Not Available'
END As GenderFullText
FROM Sales.Employees

/* Retrieve customers details with abbreviated country code */


SELECT 
	CustomerID,
	FirstName,
	LastName,
	Country,
CASE
	WHEN Country = 'Germany' THEN 'DE'
	WHEN Country = 'USA ' THEN 'US'
	ELSE 'Not Available'
END AS countryAbbr
FROM Sales.Customers


/* in large project u have lots of data */
SELECT DISTINCT country
FROM Sales.Customers

/*
above we are changing value in one column country: this only use for equal operaotor
syntax:

CASE country -> here define column name(only one column u can define)
	WHEN 'Germany' THEN 'DE'
	WHEN 'India' THEN 'IN'
	WHEN 'United States' THEN 'US'
	WHEN 'Italy' THEN 'IT'
	WHEN 'France' THEN 'FR'
	ELSE 'n/a'
END
*/


SELECT 
	CustomerID,
	FirstName,
	LastName,
	Country,

	CASE
		WHEN Country = 'Germany' THEN 'DE'
		WHEN Country = 'USA ' THEN 'US'
		ELSE 'n/a'
    END AS countryAbbr,

    CASE Country 
		WHEN  'Germany' THEN 'DE'
		WHEN 'USA ' THEN 'US'
		ELSE 'n/a'
	END AS countryAbbr2
FROM Sales.Customers

/*
#3 use case - Handling nulls
Replace NULLs with a specific value.
NULLs can lead to inaccurate results, which can lead to wrong decision-making.
*/

/*
SQL TASK: find the average scores of customers and treat Null as 0 
			additionally provide details such CustomerID and LastName
*/

-- IS NULL -> check if a column contains NULL value, return TRUE if it does

SELECT 
CustomerID,
LastName,
Score,
CASE 
	WHEN Score IS NULL THEN 0
	ELSE Score
END AS scoreclean,

AVG(CASE 
		WHEN Score IS NULL THEN 0
		ELSE Score
    END) OVER () AS AvgCustomerclean,

AVG(Score) OVER() AS AvgCustomer
FROM Sales.Customers


/*
#4 USE CASE - CONDITIONAL AGGREGATION
Apply aggregate functions only on subsets of data that fulfill certain conditions.
*/


/*
Count how many times each customers has made an order with sales greater than 30
*/


-- FLAG: Binary indicator(1,0) to be summarized to show how many times the condition is true.
-- STEP -1: Create Flag with binary values (0,1) to mark rows that meet certain criteria.
-- step -2 : summarize the binary flag
SELECT 
	CustomerID,
	SUM(CASE
			WHEN Sales > 30 THEN 1
			ELSE 0
		END)  AS TotalOrdersHighSales,
		COUNT(*) AS TotalOrders
FROM Sales.Orders
GROUP BY CustomerID

/*HAVING SUM(CASE
	WHEN Sales > 30 THEN 1
	ELSE 0
END) > 1 */


/*
CASE STATEMENT SUMMARY:
1) Evaluates a list of conditions and returns a value when the first condition is met.
RULES: The data type of the result must be matching

USE CASES: Derive New Information
1)categorizing Data
2)Mapping values
3)Handling Nulls
4)conditional Aggregations
*/
