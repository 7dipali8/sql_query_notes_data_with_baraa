/*
DATEADD(): Adds or subtracts a specific time interval to/from a date.

syntax:
DATEADD(part,interval,date) --part=year,month,days. interval= how many days,years,month ,date= manipulate the date add and subtract

Ex: DATEADD(year,2,OrderDate) --here we adding two years in orderDate
    DATEADD(month,-4,OrderDate) -- subtracting four month from OrderDate
*/


/*
Subtracted 10 days from each date
ADD 3 month for each date
ADD 2 years for each date.

*/
use SalesDB

SELECT 
OrderID,
OrderDate,
DATEADD(day,-10,OrderDate) As TenDays_Before,
DATEADD(month,3,OrderDate) AS ThreeMonthsLater,
DATEADD(year,2,OrderDate) As TwoYearsLater
FROM Sales.Orders


/*
Date calculations: 
2)DATEDIFF() : Find the difference between two dates.

syntax:
DATEDIFF(part,start_date,end_date) --part=year,month,day

ex:DATEADD(year,OrderDate,ShipDate) -- finding the difference between two dates in year
   DATEADD(month,OrderDate,ShipDate) -- finding month difference in two dates
   DATEADD(day,OrderDate,ShipDate) -- finding day difference in two dates
*/

/*  Calculate the age of employees */

SELECT 
EmployeeID,
BirthDate,
DATEDIFF(year,BirthDate,GETDATE()) As Age
FROM Sales.Employees


/* Find the average shipping duration in days for each month */

SELECT 
MONTH(OrderDate) AS OrderDatemonth,
AVG(DATEDIFF(day,OrderDate,ShipDate)) AS AvgShip
FROM Sales.Orders
GROUP BY MONTH(OrderDate)


/*
--Time Gap Analysis
Find the number of days between each order and the previous order. 
LAG(): Access a value from the previous row or records
*/
SELECT 
OrderID,
OrderDate  As currentOrderDate,
LAG(OrderDate) OVER (ORDER BY OrderDate) AS PreviousOrderDate,
DATEDIFF(day,LAG(OrderDate) OVER (ORDER BY OrderDate),OrderDate) As NumofDays
FROM  Sales.Orders

/*
DATE VALIDATION:
1)ISDATE(): check if a value is a date.
Returns 1 if the string value is a valid date.
Returns 0 if it is not valid date

Syntax: ISDATE(value)
ex: ISDATE('2025-8-20')
    ISDATE(2025)
*/

SELECT 
ISDATE('123') AS DateCheck1, --123 is not date retruns 0
ISDATE('2025-08-20') AS DateCheck2, --returns1 because it is standard format of date
ISDATE('20-08-2025') AS DateCheck3, -- returns 0 because sql follows only standard format of date
ISDATE('2025') AS DateCheck4,  --it only work with standard format and year only
ISDATE('08') AS Datecheck5 -- here month pass returns 0 because it doesn't follow standard format

SELECT ISDATE(GETDATE()) As currentDATETodays  --it return 1 means the date is valid GETDATE() shows current date

/*
converting string form of date in DATE format but last '2025-08' not in format 
go and cast the value from string to date only when the flag is 1
*/
SELECT
    -- CAST(OrderDate As DATE) AS OrderDate
    OrderDate,
    ISDATE(OrderDate),
    CASE WHEN ISDATE(OrderDate) = 1 THEN CAST(OrderDate AS DATE)
         ELSE '9999-01-01'   
        END NewOrderDate
FROM
(
    SELECT '2025-08-20' AS OrderDate UNION
    SELECT '2025-08-21' UNION
    SELECT '2025-08-23' UNION
    SELECT '2025-08'
)t

-- WHERE ISDATE(OrderDate) = 0 where we geeting orderdate 0 and neworderdate null we place dummy value '9999-01-01'


/*
CHAPTER 7 - 4
NULL FUNCTION

What is NULL? 
NULL means nothing, unknown!
NULL is not equal to anything!
- NULL is not Zero
- NULL is not empty string
- NULL is not blank space

*/

/*

OVERVIEW NULL FUNCTION:

Replace values: null --->ISNULL/COALESCE ->>40   here if value is null converted to 40 by applying function ISNULL OR COALESCE
        40 ---->NULLIF -->>NULL   here value 40 is converted to NULL using NULLIF function.

        Check for NULL values:
        NULL ---> IS NULL -> TRUE if value null exists returns result
        NULL ----> IS  NOT NULL ---> FALSE . if value is not null returns other records in column.

*/

/*
NULL FUNCTION:
1)ISNULL() : Replace 'NULL' with a specified value.

Syntax: 
ISNULL(value,replacement_value)


2)COALESCE() : Returns the first  non-null value from a list.

Syntax:
COALESCE(value1,value2,value3, ....)

     ISNULL                                  VS COALESCE
Limited to two values                        | unlimited
FAST                                         | slow
different keyword in for different Databases | Available in all databases
sql server -> ISNULL
oracle -> NVL
MYSQL -> IFNULL

*/


/*
USE CASE - HANDLING NULLS
DATA AGGREGATION
*/


/*
Find the average scores of the customers.
In some cases we have to handle null  before doing data aggregations.
*/

SELECT 
CustomerID,
Score,
COALESCE(Score,0) As Score2,
AVG(score) OVER () AS AvgScores,
AVG(COALESCE(Score,0)) OVER() AS Avgscores2
FROM Sales.Customers


/*
USE Case - Handling NULLS
MATHEMATICAL OPERATIONS
ISNULL | COALESCE use case: handles the NULL before doing mathematical operations.
*/

/*
Display the full name of customers in a single field by merging their first and last names, and add 10 bonus points to each customer's score.
*/

SELECT 
CustomerID,
FirstName,
LastName,
FirstName + ' ' + COALESCE(LastName, '') As FullName,
Score,
COALESCE(Score,0) + 10 AS ScoreWithBonus
FROM Sales.Customers

select * FROM Sales.Customers

/*
Handling NULLS - JOINS

ISNULL | COALESCE --> use case 
Handle the NULL before JOINING tables
*/

/*
Handling NULLS - SORTING DATA

ISNULL | COALESCE --> use case 
Handle the NULL before sorting Data
*/

/*
Sort the customers from lowest to highest scores, with nulls appearing last
#1) method: replace the NULLS with every big number
*/

SELECT 
CustomerID,
Score,
COALESCE(Score,999999)
FROM Sales.Customers
ORDER BY COALESCE(Score,999999)

--2nd way to handle data using case 
SELECT 
CustomerID,
Score
FROM Sales.Customers
ORDER BY CASE WHEN Score IS NULL THEN 1 ELSE 0 END,Score


/*
NULL FUNCTION:
NULLIF(): compare two expressions returns:
    - NULL, if they are equal.
    - First value, if they are not equal.

    IT accepts only 2 values.
syntax: 
NULLIF(value1,valu2) 

ex: NULLIF(Shipping_Address,'unknown')
    NULLIF(Shipping_Address,Billing_Address)
*/

/*
NULLIF USE CASE:DIVISION BY ZERO
Preventing the errors of dividing by zero
SQL TASK: 
find the sales price for each order by dividing the sales by the quantity.
*/

SELECT 
OrderID,
Sales,
Quantity,
Sales / NULLIF(Quantity,0) AS Price
FROM Sales.Orders



/*
IS NULL - Returns TRUE if the value is NULL, otherwise it returns FALSE.
Syntax: Value IS NULL
Ex: shipping_Address IS NULL
IS NOT NULL - Returns TRUE if the value IS NOT NULL, otherwise it returns FALSE
Syntax: Value IS NOT NULL
Ex:  shipping_Address IS NOT NULL
*/

/*
IS NULL  and IS NOT NULL USE CASE - FILTERING DATA

IS NULL | IS NOT NULL --> USE CASE 
Searching for missing information
*/

/* Identify the customers who have no scores */
SELECT *
From Sales.Customers
WHERE Score IS NULL

/*
SQL TASK: List all customers who have scores
*/

SELECT *
From Sales.Customers
WHERE Score IS NOT NULL

/*
IS NULL  use case - ANTI JOIN

LEFT ANTI JOIN | RIGHT ANTI JOIN ->use case
finding the unmatched rows between two tables.
*/

/* List all details for customers who have not placed any orders. */

SELECT * FROM Sales.Customers
SELECT * FROM Sales.Orders
/* LEFT ANTI JOIN: All rows from the left table without matches in the right table. */


SELECT C.*, 
O.OrderID
FROM Sales.Customers AS C
LEFT JOIN Sales.Orders AS O
ON C.CustomerID=O.CustomerID 
WHERE O.CustomerID IS NULL


/*NULL VS EMPTY VS Space 
NULL - means nothing, unknown
EMPTY STRING '' - string value has zero characters
BLANK SPACE '' - string value has one or more space characters */



WITH Orders AS (
SELECT 1 Id, 'A' Category UNION
SELECT 2, NULL UNION
SELECT 3, '' UNION
SELECT 4, '  '
)
SELECT 
*,
DATALENGTH (Category) AS CategoryLen
FROM Orders


/* Handling NULLS - DATA POLICY 

DATA POLICY - set of rules that defines how data should be handled.

#1 DATA POLICY - only use NULLs and empty strings, but avoid blank spaces.
TRIM() - remove unwanted leading and trailing spaces from a string.
*/

/*
WITH Orders AS (
SELECT 1 Id, 'A' Category UNION
SELECT 2, NULL UNION
SELECT 3, '' UNION
SELECT 4, '  '
)
SELECT 
*,
DATALENGTH (category) CategoryLen,
DATALENGTH(TRIM(Category))  policy1
FROM Orders

*/


/*
WITH Orders1 AS (
SELECT 1 Id, 'A' Category1 UNION
SELECT 2, NULL UNION
SELECT 3, '' UNION
SELECT 4, '  '
)
SELECT 
*,
TRIM(Category1)  AS policy1
FROM Orders1 */


/*
# 2 DATA POLICY - only use NULL and avoid using empty strings and blank spaces
*/

/*
WITH Orders AS (
SELECT 1 Id, 'A' Category UNION
SELECT 2, NULL UNION
SELECT 3, '' UNION
SELECT 4, '  '
)
SELECT 
*,
TRIM(Category)  AS Policy1,
NULLIF(TRIM(Category),'') AS Policy2
FROM Orders
*/

/*
#3 DATA POLICY:
use the default value 'unknown' and avoid using nulls,empty strings, and blank spaces.

*/

/*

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
*/

/*
When to use DATA POLICY:
1) don't use  policy1
2) DATA POLICY 2 usecase - replacig empty strings and blanks with NULL 
during data preparation before inserting into a database to optimize storage and performance.

3)Replacing empty strings, blanks,NULL with default value 
during data preparation before using it in reporting to improve readability and reduce confusion.

NULL function summary:
*/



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
