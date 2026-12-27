create database employee ; 
use employee;
create table Department ( department_ID int primary key, Department_name varchar(100));
create table location ( location_ID int primary key, location varchar(30));
create table employee ( employee_ID int primary key, employee_name varchar(50), gender enum("M","F"), age int, hire_date date, designation varchar(100), department_id int , location_id int , salary decimal(10,2)); 
alter table employee add ( email_id varchar(50));
alter table employee modify column designation varchar(150);  
alter table employee drop column age;
alter table employee rename column hire_date to date_of_joining; 
rename table department to department_info; 
rename table location to locations; 
truncate table employee; 
drop table employee; 
drop database employee; 
create database employee; 
use employee; 
create table department ( department_ID int primary key, department_name varchar(50) not null unique);
create table location ( location_ID int primary key auto_increment, location varchar(30) not null unique);
create table employee ( employee_ID int primary key, employee_name varchar(50) not null , gender enum("M","F"), age int check (age>= 18), hire_date date default (current_date), designation varchar(100), department_id int , location_id int , salary decimal(10,2)); 
alter table employee add 
constraint fk_emp_dept foreign key (department_id) 
references  department (department_id), add
constraint fk_emp_loc foreign key (location_id)
references location (location_id);
select * from employee