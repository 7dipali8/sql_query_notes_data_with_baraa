/* 
FILTERING DATA :
	WHERE operators:
	 1) comparison  operators:
	  1) = -> checks if two values are equal
*/
-- Retrive all customers from Germany
SELECT * 
FROM customers
WHERE country = 'Germany'


-- 2) <> != -> checks if two values are not equal

/*
SQL TASK:
	Retrieve all customers who are not from Germany
*/


SELECT *
FROM customers
WHERE country != 'Germany'


-- 3) > : check if a value is greater than another value.

/*
SQL TASK:
	Retrieve all customers with a score greater than 500
*/

SELECT *
FROM customers
WHERE score > 500


-- 4) >= : checks if a value is greater than or equal to another value
/*
	SQL TASK:
		Retrieve all customers with a score of 500 or more
*/



SELECT *
FROM customers
WHERE score >= 500

-- 5) <  : checks if a value is less than another value
/*
SQL TASK:
	Retrieve all customers with a score less than 500
*/

SELECT *
FROM customers
WHERE score < 500


-- 6) <=  : checks if a value is less than or equal to another value
/*
SQL TASK:
	Retrieve all customers with a score of  500 or less
*/

SELECT *
FROM customers
WHERE score <= 500


/*
LOGICAL OPERATORS:
 1) AND 2) OR  3) NOT

 1) AND: ALL conditions must be 'TRUE'.all conditions must be true in where clause to keep the row in the results.
*/

/*
SQL TASK:
	Retrieve all customers who are from the USA AND have a score greater than 500
*/


SELECT *
FROM customers
WHERE country = 'USA' AND score > 500


 /*
 2) OR: At least one condition must be 'TRUE'.one conditions must be true in where clause to keep the row in the results.
*/

/*
SQL TASK:
	Retrieve all customers who are either from the USA OR have a score greater than 500
*/

SELECT *
FROM customers
WHERE country = 'USA' OR score > 500


/*
3) NOT : (Reverse)  Excludes maching values -> if not operator is applied exact condition opposite output u will get. if u want country = 'UK' excluding uk all result will be shown in output.

*/

/*
Retrieve all customers with a score NOT less than 500
*/

SELECT * 
FROM customers
WHERE NOT score < 500




/*
BETWEEN: check if a value is within a specific range. range u checking is  in the range or out-off range

*/

/*
Retrieve all customers whose score falls in the range between 100 and 500
*/

SELECT *
FROM customers
WHERE score Between 100 AND 500

-- Explicit comparisons clearly show that both boundaries are included. use this comparison operator than using between
SELECT *
FROM customers
WHERE score >= 100 AND score <= 500

/* Membership operator:
  1) IN  2) NOT IN
  
  1)IN operator: check if a value exists in a list
  2)NOT IN operator: check if a value does not exist in list
 */

  SELECT *
  FROM customers
  WHERE country IN ('Germany','USA')

  SELECT *
  FROM customers
  WHERE country NOT IN ('Germany','USA')

  /*Search operator:
  LIKE OPERATOR : you can find the pattern using 1) % -> anything u cant find 0 character, 1 character, many character
  eg: M% -> here 1st character should be M after M any character can come
  Martin,Ma,M. Emma -> not accepted in output
  %in -> here last 2 character must in.
  eg: Martin,vin,in . Jasmine -> not accepted.

  %r% -> here r should be present either in middle or start or in end.
  eg: MAria,peter,Rayan,R. Alice -> not accpeted because r is not present in result

  2) _ -> underscore is used to find exact 1 character .

  eg) __b% -> in this pattern our 3rd character should be b only. 
  */

  /*
  find all customers whose first name starts with 'M'
  */

  SELECT * 
  FROM customers 
  WHERE first_name LIKE 'M%'


  SELECT *
  FROM customers
  WHERE first_name LIKE '%n'


  /*
  Find all customers whose first name contains 'r'
  */
  SELECT *
  FROM customers
  WHERE first_name LIKE '%r%'

  /*
  Find all customers whose first name has 'r' in the third position
  */
  
  SELECT *
  FROM customers
  WHERE first_name LIKE '__r%'