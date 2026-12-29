create database employee;
use employee;

create table departments
(
department_id int primary key,
department_name varchar(100)
);
 
create table location
(
location_id int primary key,
location varchar(30)
);

create table employees
(
employee_id int primary key,
employee_name varchar(50),
gender enum('M','F'),
AGE int,
HIRE_DATE DATE,
DESIGNATION VARCHAR(100),
DEPARTMENT_ID INT,
LOCATION_ID INT,
SALARY DECIMAL(10,2),
FOREIGN KEY (DEPARTMENT_ID) references DEPARTMENTS(DEPARTMENT_ID),
FOREIGN KEY (LOCATION_ID) references LOCATION(LOCATION_ID)
);
SELECT * FROM DEPARTMENTS;
SELECT * FROM LOCATION;
SELECT * FROM EMPLOYEES;

ALTER TABLE EMPLOYEES ADD EMAIL VARCHAR(100);
ALTER TABLE EMPLOYEES MODIFY DESIGNATION VARCHAR(250);
alter table employees drop column age;
alter table employees rename column hire_date to date_of_joining;

rename table departments to Departments_info;
rename table location to locations;

truncate table employees;

drop table employees;
drop database employee;

drop database if exists employee;
create database employee;
use employee;

create table departments
(
department_id int primary key,
department_name varchar(100) unique not null
);

create table location
( 
location_id int primary key auto_increment,
location varchar(30) unique not null
);

create table employees
(
employee_id int primary key,
employee_name varchar(50) not null,
gender enum('m','f'),
age int check(age>=18),
hire_date date default (current_date),
designation varchar(100),
department_id int,
location_id int,
salary decimal(10,2),
FOREIGN KEY (DEPARTMENT_ID) REFERENCES DEPARTMENTS(DEPARTMENT_ID),
FOREIGN KEY (LOCATION_ID) REFERENCES LOCATION(LOCATION_ID)
);

select * from departments;
select * from location;
select * from employees;