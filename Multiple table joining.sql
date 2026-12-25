USE SalesDB
 
/*
Task: Using SalesDB, Retrieve a list of all orders, along with the related customer,product,
and employee details. For each order, display: Order ID, Customer's name, Sales, Price, Sales person's name
*/

SELECT
	o.OrderID,
	o.sales,
	c.FirstName AS CustomerFirstName,
	c.LastName AS CustomerLastName,
	p.Product As ProductName,
	p.price,
	e.FirstName AS EmployeerFirstName,
	e.LastName AS EmployeerLastName
FROM Sales.Orders AS o
LEFT JOIN Sales.Customers As c
ON o.CustomerID = c.CustomerID
LEFT JOIN Sales.Products As p
ON o.ProductID = p.ProductID
LEFT JOIN Sales.Employees As e
ON o.SalesPersonID = e.EmployeeID




SELECT *
FROM Sales.Orders


SELECT * FROM Sales.Customers;

SELECT * FROM Sales.Employees;
SELECT * FROM Sales.Orders;

SELECT * FROM Sales.OrdersArchive;

SELECT * FROM Sales.Products;



