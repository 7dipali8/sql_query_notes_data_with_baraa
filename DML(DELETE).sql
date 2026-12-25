
/* 
DELETE : remove the already existing rows in table

DELETE SYNTAX:

DELETE FROM table_name
WHERE <condition>

if where condition is applied all rows is deleted from table 
NOTE: always use 'WHERE' to avoid DELETING all rows unintentionally
*/


/* 

SQL TASK:
	Delete all customers with an ID greater than 5
*/
-- without a where ,all rows will be updated! and u get empty table

DELETE from customers
WHERE id > 5

-- check with SELECT before running DELETE to avoid deleting the wrong data

SELECT * from customers


/* 
DELETE all data  from table persons
*/

-- delete and truncate do all the same work and  delete all data .truncate is more faster than delete.
-- delete check the log and protocols in background that's why it takes more time
-- TRUNCATE: clears the whole table at once without checking or logging
DELETE FROM person --use this cmd for small table --but structure of table still exists and same in truncate
TRUNCATE TABLE person
SELECT * FROM person