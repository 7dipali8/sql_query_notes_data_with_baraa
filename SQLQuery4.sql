/*
DDL command - 1) create : empty table created
syntax: create table tabel_name(
		col1_name data_type constraint,
		col2_name data_type constraint,
		constraint primary_keyname primary key (col_name))
*/ 

/* 
	create a tabel called person with columns: id, person_name, birth_date and phone
*/

 CREATE TABLE person (
	id INT NOT NULL,
	person_name VARCHAR(50) NOT NULL,
	birth_date DATE,
	phone VARCHAR(15) NOT NULL,
	CONSTRAINT pk_person PRIMARY KEY (id)
	)
	
	
	select * from person

	

