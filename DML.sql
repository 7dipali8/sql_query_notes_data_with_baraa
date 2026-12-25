
/* DML -DATA MANIPULATION LANGUAGE -1)INSERT 2)UPADATE 3)DELETE

note: 1) if no colus are specified , sql expects values for all colums
      2)Match the number of columns and values
syntax for INSERT:

INSERT INTO table_name (column1,column2,column3,...)
VALUES (value1, value2, value3 ,..), 
VALUES (value1, value2, value3 ,..), ----multiple values u can insert in ttable
*/

INSERT INTO customers(id,first_name, country, score)
VALUES 
(6 ,'Anna', 'USA',Null),
 (7, 'Sam',NULL, 100),
 (8,'USA','Max',Null)

    -- ('Max',9,'Max',null) -> order is important 

    select * from customers
/*
rule remember:
    1) colums and values must be in the same order when u are inserting valuesin table.
    2) Maching Data Types, Column Count & Constraints
    3) you can skip the columns if you insert values for every column
    Always list columns explicitly for clarity and maintainability
    */

    INSERT INTO customers 
    VALUES
        (9,'Andreas','Germany',Null)
        select * from customers
-- inserting values in 2 columns
    INSERT INTO customers (id,first_name)
    VALUES
        (10,'Sahra')
          select * from customers
-- columns not included in INSERT become NULL(unless a default or constraint exists)


/* 
SQL task:
    copy or insert data from 'customers' table into 'persons'
*/

-- 2nd type of insert from the source table customers to target table person. the data is inserted from customers table to person table

INSERT INTO person (id,person_name, birth_date,phone)
SELECT 
id,first_name,
NULL,
'Unknown'
FROM customers

SELECT * FROM person


/* 
UPDATE : It is used to change the content of already existing rows

UPDATE SYNTAX:
    
       UPDATE table_name
       SET col1 = val1,
            col2 = val2
       WHERE <condition>
NOTE: Always use WHERE to avois updating all rows unintentionally


sql task:
    change the score of customer with ID 6 to 0
*/

SELECT * FROM customers

UPDATE customers
SET score = 0
WHERE id = 6

-- check with SELECT before running UPDATE to avoid updating the wrong data

SELECT *
FROM customers
WHERE id = 6

/* 
Change the score of customer with ID 10 to 0 and UPDATE the country to 'UK'
*/
-- this cmd is run to see the table and then use 
SELECT * 
FROM customers

-- it used to update the rows values with score and country
UPDATE customers
SET score = 0,
    country = 'UK'
WHERE id = 10
 
-- checking the output of particular rows in table 
SELECT *
FROM customers
WHERE id = 10


/* 
UPDATE all customers with a NULL score by setting their score to 0
*/

SELECT * FROM customers
where score IS NULL

UPDATE customers
SET score = 0
WHERE score IS NULL

SELECT * FROM customers







/*
UPDATE customers
SET score = 750
WHERE id = 3

UPDATE customers
SET score = NULL
WHERE id = 9

*/

