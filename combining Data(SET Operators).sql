USE SalesDB


SELECT 
FirstName,
LastName
FROM Sales.Customers

UNION

SELECT 
FirstName,
LastName
FROM Sales.Employees

/* Datatype of firstcolumns in customers table customerID is int  different from datatype in employee table first columns FirstName datatype is VARCHAR
Conversion failed when converting the varchar value 'Frank' to data type int
*/
SELECT 
CustomerID, -- INT datatype
LastName
FROM Sales.Customers

UNION

SELECT 
FirstName, -- Varchar datatype
LastName
FROM Sales.Employees

 -- Datatype of columns is same in the both the query
SELECT 
CustomerID,
LastName
FROM Sales.Customers

UNION

SELECT 
EmployeeID,
LastName
FROM Sales.Employees

/*
Rule 4: ORDER OF COLUMNS
The order of the columns in each query must be the same
sql map the first column from the first query with the first columns with second query.They have different datatype 1st column in 1st query- varchar and 1st column in 2nd query INT datatype throws and error. 
 Conversion failed when converting the varchar value 'Goldberg' to data type int.
 */
 
SELECT 
LastName,
CustomerID
FROM Sales.Customers

UNION

SELECT 
EmployeeID,
LastName
FROM Sales.Employees


SELECT 
CustomerID,
LastName
FROM Sales.Customers

UNION

SELECT 
EmployeeID,
LastName
FROM Sales.Employees





/*
Rule 5:columns Aliases
The columns names in the result set are determined by the column names specified in the first query.
*/

SELECT 
CustomerID AS ID,
LastName AS Last_Name
FROM Sales.Customers

UNION

SELECT 
EmployeeID,
LastName
FROM Sales.Employees

/*
6 Rule: CORRECT COLUMNS:
Even if all rules are met and SQL shows no errors,the result may be incorrect.
Incorrect column selection leads to inaccurate results.

you are responsible of mapping the informations between queries correctly because SQL doesn't understand the content and the informations of your tables of your queries. 
And if u don't match the informations correctly between the queries , you will get inaccurate and wrong results in the output.
Matching correct information.
*/

-- result shows but in firstname u will see the last name .in lastname u will see the firstname of customer here  result is getting mixed it reduces the data quality.

SELECT 
FirstName,
LastName
FROM Sales.Customers

UNION

SELECT 
LastName,
FirstName
FROM Sales.Employees


SELECT 
FirstName,
LastName
FROM Sales.Customers

UNION

SELECT 

FirstName,
LastName
FROM Sales.Employees


/*
Rules of SET OPERATORS
1)ORDER BY can be used only once
2)Same Number of columns
3)Matching Data Types
4)Same order of columns
5)First query controls Aliases
6)Mapping Correct columns
*/


/*
SET OPERATOR
1)UNION:
- Returns all distinct rows from both queries
- Remove duplicate rows from the result.
*/

/*
SQL TASK:
combine all data from employees and customers into one table
*/


SELECT 
FirstName,
LastName
FROM Sales.Customers

UNION

SELECT
FirstName,
LastName
FROM Sales.Employees


-- order of queries in union operation does not affect the result


SELECT 
FirstName,
LastName
FROM Sales.Employees

UNION

SELECT
FirstName,
LastName
FROM Sales.Customers


/*
2) UNION ALL:
Returns all rows from both queries, including duplicates.

When to use UNION ALL VS UNION


UNION ALL is generally faster than UNION because it doesn't remove duplicates.
- if you're confident there are no duplicates, use UNION ALL.
- USE UNION ALL to find duplicates and quality issues.
*/


/*
SQL TASK:
combine the data from employees and customers into one table, including duplicates.
*/
SELECT 
FirstName,
LastName
FROM Sales.Employees

UNION ALL

SELECT
FirstName,
LastName
FROM Sales.Customers


/*
3) EXCEPT (minus) - remove the same value (intersect)
- Returns all distinct rows from the first query that are not found in the second query.
- It is the only one where the order of queries affects the final result.
- remove duplicates from result set.
*/

/*
SQL TASK: Find Employess who are not customers at the same time
*/

SELECT 
FirstName,
LastName
FROM Sales.Employees
EXCEPT
SELECT
FirstName,
LastName
FROM Sales.Customers


/*
SQL TASK: Find customers who are not employess at the same time
*/
-- The order of queries in a EXCEPT does affect the result !!

SELECT 
FirstName,
LastName
FROM Sales.Customers
EXCEPT
SELECT
FirstName,
LastName
FROM Sales.Employees


/*
4)INTERSECT:(inner join)
Returns only the rows that are common in both queries.
- remove the duplicates.
- order of queries does not matter.
*/

/*
Find employees who are also customers
*/



SELECT 
FirstName,
LastName
FROM Sales.Employees
INTERSECT
SELECT
FirstName,
LastName
FROM Sales.Customers

/*
UNION use cases - combine information
sql task:
orders are stored in separate tables(Orders and OrderArchive).
combine all orders into one report without duplicates.

*/
-- Never use an asterick(*) to combine tables; lisst needed columns instead.

SELECT * FROM Sales.Orders
UNION
SELECT * FROM Sales.OrdersArchive

-- we need a list of all columns from table Orders and OrdersArchive. go to view and object explorer and then select the table and right click on table name. select Top 1000 Rows. we have alll the columns names from the table.
-- include additional column to indicate the source of each row

SELECT 
'Orders' AS SourceTable,
       [OrderID]
      ,[ProductID]
      ,[CustomerID]
      ,[SalesPersonID]
      ,[OrderDate]
      ,[ShipDate]
      ,[OrderStatus]
      ,[ShipAddress]
      ,[BillAddress]
      ,[Quantity]
      ,[Sales]
      ,[CreationTime]
  FROM Sales.Orders

  UNION

  SELECT 
  'OrdersArchive' As SouceTable,
   [OrderID]
      ,[ProductID]
      ,[CustomerID]
      ,[SalesPersonID]
      ,[OrderDate]
      ,[ShipDate]
      ,[OrderStatus]
      ,[ShipAddress]
      ,[BillAddress]
      ,[Quantity]
      ,[Sales]
      ,[CreationTime]
  FROM Sales.OrdersArchive
  ORDER BY OrderID


  /* EXCEPT USE CASES : DELTA DETECTION
  how to combine data between different table .
  We can use the 'except' in order to find the delta between two batches of data.
  Data engineers build data pipelines in order to load daily new data from the source systems to a data warehourse or a data lake 
  Now , in those data pipelines, we have to build a logic in order to identify what are the new data that is generated from the source  system in order to insert it in the data warehouse.one way to do it is to use set operator EXCEPT in order to compare the current data with the previous load.
  in table1 we have two customer. load those two customers into data warehouse. so in data warehouse we will get as well one and two  this is for 1st day .for second data new data is generated the if data is same that data is not inserted only new data is inserted in data warehouse
 
 */

 /*
 
 EXCEPT USE CASES - DATA COMPLETENESS CHECK
 if u are doing data migrations, you can use EXCEPT in order to check the data quality to check data completenesss.
 EXCEPT operator can be used to compare tables to detect discrepanies between databases.



 */
