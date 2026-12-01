create database companyDB
go
use companyDB
go 
create schema sales
go
create table sales.employee (
employee_id int  not null ,
first_name varchar(20),
last_name varchar(20),
salary decimal
)
alter table sales.employee
alter column employee_id int not null
alter table sales. employee 
add constraint pk_employee 
primary key (employee_id)
create sequence sales.employee_sequence
as int
start with 1
increment by 1
go
alter table sales.employee
add hire_date date
--Select all columns from the "employees" table.
select * 
from sales.employee
--Retrieve only the "first_name" and "last_name" columns from the "employees" table.
select first_name , last_name
from sales.employee
--Retrieve "full name" as a one column from "first_name" and "last_name" columns from the "employees" table.
select first_name+' '+last_name full_name
from sales.employee
--Show the average salary of all employees. (Use AVG() function)
select avg(salary) avg_salary
from sales.employee
--Select employees whose salary is greater than 50000.
select salary
from sales.employee
where salary > 50000
--Retrieve employees hired in the year 2020.
select hire_date
from sales.employee 
where  hire_date >='1/1/2020'
and hire_date < '1/1/2021'
--List employees whose last names start with 'S'.
select last_name
from sales.employee
where last_name  like 's%'
--Display the top 10 highest-paid employees
select top 10 *
from sales.employee
order by salary desc
--Find employees with salaries between 40000 and 60000.
select salary
from sales.employee
where salary between 40000 and 60000
--Show employees with names containing the substring 'man'.
select first_name
from sales.employee
where first_name like '%man%'
--Display employees with a NULL value in the "hire_date" column.
select hire_date
from sales.employee
where hire_date is null
--Select employees with a salary in the set (40000, 45000, 50000).
select salary
from sales.employee 
where salary in('40000','45000','50000')
--Retrieve employees hired between '2020-01-01' and '2021-01-01'.
select hire_date
from sales.employee 
where  hire_date >='1/1/2020'
and hire_date < '1/1/2021'
--List employees with salaries in descending order.
select salary 
from sales.employee
order by salary  desc
--Show the first 5 employees ordered by "last_name" in ascending order.
select top 5 *
from sales.employee
order by last_name asc
--Display employees with a salary greater than 55000 and hired in 2020.
select salary , hire_date
from sales.employee
where salary > 55000
and hire_date between '1/1/2020'and '1/1/2021'
--Select employees whose first name is 'John' or 'Jane'.
select first_name 
from sales.employee
where first_name in ('john','jane')
--List employees with a salary ≤ 55000 and a hire date after '2022-01-01'.
select salary , hire_date
from sales.employee
where salary <= 55000
and hire_date > '1/1/2021'
--Retrieve employees with a salary greater than the average salary.
select salary 
from sales.employee
where salary > 
(
select avg(salary)
from sales.employee
)
--Display the 3rd to 7th highest-paid employees. (Use OFFSET and FETCH)
select *
from sales.employee
order by salary desc
offset 2 rows
fetch next 5 rows only
--List employees hired after '2021-01-01' in alphabetical order.
select first_name , hire_date
from sales.employee
where hire_date > '1/1/2021'
order by first_name asc
--Retrieve employees with a salary > 50000 and last name not starting with 'A'.
select salary,last_name 
from sales.employee
where salary > 50000 
and last_name not like 'a%'
--Display employees with a salary that is not NULL.
select *
from sales.employee
where salary is not null
--Show employees with names containing 'e' or 'i' and a salary > 45000.
select first_name , salary 
from sales.employee
where first_name like '%[ei]%'
and salary >45000
--Create a new table named "departments" with columns:
create table sales.departments 
(
department_id int primary key,
department_name varchar(20),
manager_id int REFERENCES sales.employee(employee_id)
)
alter table sales.employee
add department_id int
alter table sales.employee
add constraint fk_employee
foreign key ( department_id)
references sales.departments ( department_id)
--Retrieve all employees with their department names (Use INNER JOIN).
select first_name ,department_name 
from sales.employee m
join sales.departments d
on m.department_id = d.department_id
--Retrieve employees who don’t belong to any department (Use LEFT JOIN and check for NULL).
select first_name , department_name 
from sales.employee m
left join sales.departments d
on m.department_id = d.department_id
where d.department_name is null
order by m.department_id
--Show all departments and their employee count (Use JOIN and GROUP BY).
select department_name , count(*) count_employee
from sales.employee m
left join sales.departments d
on m.department_id = d.department_id
group by department_name
--Retrieve the highest-paid employee in each department (Use JOIN and MAX(salary)).
select department_name,max(salary) max_salary
from sales.employee m
join sales.departments d
on m.department_id = d.department_id
group by department_name


---create a table Employees with columns: Id, FirstName, LastName, Salary.
create table employees
(
id int primary key,
first_name varchar(20) ,
last_name varchar(20) , 
salary int 
)
create procedure GetAllEmployees
as 
begin
select *
from employees
end
--2- Create a stored procedure GetHighSalaryEmployees with one input parameter @MinSalary which Select all employees with Salary > @MinSalary
create procedure GetHighSalaryEmployees(@minsalary decimal)
as 
begin
select *
from employees
where Salary > @MinSalary
end
--3- Create AddEmployee SP with @FirstName, @LastName, @Salary which Insert a new row into Employees. 
create procedure AddEmployee(@first_name varchar(20) , @last_name varchar(20) , @salary decimal)
as 
begin
insert into employees (first_name,last_name,salary)
values (@first_name,@last_name,@salary)
end
--Create a table EmployeeLog(Id, EmployeeId, Action, ActionDate).
create table EmployeeLog
(
id int primary key,
employeeid int,
action varchar(20),
actiondate date
)
create trigger trigger_log
on Employees
after insert 
as begin 
insert into EmployeeLog(employeeid,action,actiondate)
 SELECT
    id,
    'INSERT',
    GETDATE()
    FROM inserted;
end
exec GetAllEmployees
exec GetHighSalaryEmployees 5000

