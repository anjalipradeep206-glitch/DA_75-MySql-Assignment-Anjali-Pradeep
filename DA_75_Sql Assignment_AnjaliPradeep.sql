create database employee;
use  employee;
-- Table Creation
create table departments(
						department_id int primary key,
                        department_name varchar(100)
                        );
create table Location(
					Location_id int primary key,
                    location varchar(30)
                    );
create table employees(
					employee_id int primary key,
                    employee_name varchar(50),
                    gender enum('M','F'),
                    age int,
                    hire_date date,
                    designation varchar (100),
                    department_id int,
                    location_id int,
                    salary decimal(10,2),
                    foreign key (department_id)
                    references departments (department_id),
                    foreign key (location_id)
                    references Location(Location_id)
                    );
show tables;
-- Table Alteration
-- Add a new column named "email" to the Employees table to store employee email addresses.
alter table employees add email varchar(100);
-- Modify the data type of the "designation" column in the Employees table to support a wider range of values.
alter table employees modify designation varchar (250);
-- Drop the “age” column from the Employees table.
alter table employees drop column age;
-- Rename the “hire_date” column to “date_of_joining”.
alter table employees rename column hire_date to date_of_joining;

-- Rename the "Departments" table to "Departments_Info".
rename table departments to Departments_info;
-- Rename the "Location" table to "Locations".
rename table location to Locations;

-- Table Truncation (TRUNCATE): Write an SQL statement to truncate the Employees table.
show tables;
truncate table employees;
--  Database & Table Dropping (DROP): Write the SQL statements to drop the Employees table and then the “employee” database.
drop table employees;
drop database employee;

create database employee;
use  employee;
create table departments(
						department_id int primary key,
                        department_name varchar(100) not null unique
                        );
create table Location(
					Location_id int primary key auto_increment,
                    location varchar(30) not null unique
                    );
drop table employees;
create table employees(
					employee_id int primary key,
                    employee_name varchar(50) not null,
                    gender enum('M','F'),
                    age int check (age>=18),
                    hire_date date default (current_date),
                    designation varchar (100),
                    department_id int,
                    location_id int,
                    salary decimal(10,2),
                    foreign key (department_id)
                    references departments (department_id),
                    foreign key (location_id)
                    references Location(Location_id)
                    );
show tables;
desc  employees;
desc  location;
desc departments;
