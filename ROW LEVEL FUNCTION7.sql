/*
Show a list of Customers first names together with their country in one column.
*/


select * from customers


/*
String function

1) CONCAT() - combine multiple strings into one value
*/
SELECT 
first_name,
country,
CONCAT(first_name,'-',country) AS name_country
FROM customers


/*
2) UPPER() - converts all characters to uppercase
3) LOWER() - converts all characters to lowercase
*/


/*
2) LOWER():
sql Task: transform the customer's first name to lowercase

3)UPPER():
sql task: transform the customer's first name to uppercase
*/



SELECT 
first_name,
country,
CONCAT(first_name,'-',country) AS name_country,
LOWER(first_name) AS lower_name ,
UPPER(first_name) AS upper_name
FROM customers


/*
4) TRIM() : Removes Leading and Trailing spaces in string value. remove spaces at start and end of a string value.
*/

SELECT 
first_name,
LEN(first_name) As len_name,
LEN(TRIM(first_name)) AS len_trim_name,
LEN(first_name) - LEN(TRIM(first_name)) AS flag
FROM customers
WHERE LEN(first_name) != LEN(TRIM(first_name))
-- WHERE first_name != TRIM(first_name)


-- space count as character : john - 5 length because the space is in starting in john
SELECT 
first_name,
LEN(first_name) As len
FROM customers
WHERE first_name != TRIM(first_name)

/*
5) REPLACE(): 
replace specific character with a new character.

syntax: 
SELECT 
'value',
REPLACE('value','oldvalue','newvalue')


*/
SELECT 
'123-456-7890' As phone,
REPLACE('123-456-7890', '-','') AS clean_phone


SELECT 
'123-456-7890' As phone,
REPLACE('123-456-7890', '-','/') AS clean_phone

-- replace file extence from txt to csv

SELECT
'report.txt' AS old_filename,
REPLACE('report.txt','.txt','.csv') As  new_filename


/*calculation:
6)LEN(): count how many character in one value.
sql task: calculate the length of each customers's first name.
*/

SELECT 
first_name,
LEN(first_name) AS len_name
FROM customers



/*
SQL TASK: Retrieve the first two characters of each first name.
*/

SELECT 
	first_name,
	LEFT(first_name,2) 
FROM customers

-- after applying TRIM()
SELECT 
	first_name,
	LEFT(TRIM(first_name),2) AS first_2_char
FROM customers


/*
Retrieve the last two characters of each first name.
*/

SELECT 
first_name,
RIGHT(first_name,2) AS last_2_char
FROM customers


SELECT 
first_name,
LEFT(TRIM(first_name),2)AS first_2_char,
RIGHT(first_name,2) AS last_2_char
FROM customers

/*
7)SUBSTRING():
Extracts a part of string at a specified position.

SUBSTRING(value,start position,length)
*/

/*
Retrieve a list of customer's first names removing the first characters
*/
SELECT 
	first_name,
	SUBSTRING(first_name,2,4) As sub_name
FROM customers