## Q.1  Create a New Database and  Table for Employees

##Task: Create a new database named company_db and Create a table named enployees with the following columns:
## employee_id[int, primary key], first_name[varchar(50)], last_name[varchar(50)], department[varchar(50)], salary(int), hire_date(DATE)

## ANS:

Create database company_db;
use company_db;

create table employees (
employee_id int primary key,
first_name varchar (50),
last_name varchar(50),
department varchar(50),
salary int,
hire_date date
);

SELECT * from employees;
## DONE QUESTION 1
-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
## Q.2  Insert Data into Employees Table

##Task: Insert the following sample records into the employees table.
## employee_id (101 102 103 104 105), first_name (Amit Riya Raj Neha Arjun), last_name (Sharma Kapoor Mehta Verma Singh) department (HR Sales IT IT Finance)salary (50000 75000 90000 85000 60000) 
## hire_date (2020-01-15 2019-03-22 2018-07-11 2021-09-01 2022-02-10)

## ANS:

insert into employees (employee_id, first_name, last_name, department, salary, hire_date)
values
(101, 'Amit', 'Sharma', 'HR', 50000, '2020-01-15'),
(102, 'Riya', 'Kapoor', 'Sales', 75000, '2019-03-22'),
(103, 'Raj', 'Mehta', 'IT', 90000, '2018-07-11'),
(104, 'Neha', 'Verma', 'IT', 85000, '2021-09-01'),
(105, 'Arjun', 'Singh', 'Finance', 60000, '2022-02-10');

select * from employees;
## DONE Question 2
 ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
 
 ## Q.3 Display All Employee Records Sorted by Salary (Lowest to Highest)
 
 ## ANS:
 
 select * from employees
 order by salary asc;
 
 ## DONE question 3
 ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
## 	Q.4 Show Employees Sorted by Department (A–Z) and Salary (High → Low)

## ANS:
select * from employees
order by department asc, salary desc;

## DONE question 4
------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- 

## Q.5  List All Employees in the IT Department, Ordered by Hire Date (Newest First)

## ANS:

select * from employees
where department = 'IT'
ORDER BY hire_date desc;

## DONE question 5
-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------

## Q.6 Create and Populate a Sales Table
##Task: Create a table sales to track sales data:
##sale_id (1, 2, 3, 4, 5) customer_name (Aditi Rohan Aditi  Meena Rohan) amount (1500 2200 3500 2700 4500) sale_date (2024-08-01 2024-08-03 2024-09-05 2024-09-15 2024-09-25)

## ANS:

create table sales (
sales_id int primary key,
customer_name varchar(50),
amount int,
sales_date date
);

INSERT INTO sales (sales_id, customer_name, amount, sales_date)
values
(1, 'Aditi', 1500, '2024-08-01'),
(2, 'Rohan', 2200, '2024-08-03'),
(3, 'Aditi', 3500, '2024-09-05'),
(4, 'Meena', 2700, '2024-09-15'),
(5, 'Rohan', 4500, '2024-09-25');


select * from sales;

## DONE question 6
-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
##Q.7 Display All Sales Records Sorted by Amount (Highest → Lowest)
## Hint: Use ORDER BY amount DESC.

## ANS:
select * from sales 
order by amount desc;
## DONE question 7
-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
## 	Q.8 Show All Sales Made by Customer “Aditi”
##Hint: Use WHERE customer_name = 'Aditi'.

## ANS:
SELECT * FROM sales
WHERE customer_name = 'Aditi';

## DONE question 8
##-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------