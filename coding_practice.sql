CREATE TABLE IF NOT EXISTS Employee (
    id INT PRIMARY KEY,
    name VARCHAR(50),
    salary DECIMAL(10, 2),
    department_id INT
);

CREATE TABLE IF NOT EXISTS Department (
    id INT PRIMARY KEY,
    name VARCHAR(50)
);

WITH RankedSalaries AS (
    SELECT 
        d.name AS Department,
        e.name AS Employee,
        e.salary AS Salary,
        DENSE_RANK() OVER (PARTITION BY e.department_id ORDER BY e.salary DESC) AS salary_rank
    FROM Employee e
    JOIN Department d ON e.department_id = d.id
)
SELECT 
    Department,
    Employee,
    Salary
FROM RankedSalaries
WHERE salary_rank = 1;


CREATE TABLE IF NOT EXISTS Employees (
    employee_id INT PRIMARY KEY,
    name VARCHAR(50),
    department VARCHAR(30),
    salary INT
);

INSERT INTO Employees (employee_id, name, department, salary)
VALUES
    (101, 'Arun', 'IT', 25000),
    (102, 'Priya', 'HR', 30000),
    (103, 'Kumar', 'Sales', 28000),
    (104, 'Divya', 'IT', 35000),
    (105, 'Ravi', 'Finance', 32000);

SELECT *
FROM Employees;

SELECT name
FROM Employees;

SELECT name, salary
FROM Employees;

SELECT employee_id, department
FROM Employees;

SELECT name, department, salary
FROM Employees;

#---DAY 02---

create table employee (
employee_id int primary key,
name varchar(50),
department varchar(50),
salary int
);

insert into employee value
(101,'arthur','cowboy',10000),
(102,'fraklin','robber',50000),
(103,'traver','dopeguy',20000),
(104,'jason','plumber',30000);

select * from employee;

----OUTPUT----
employee_id,name,department,salary
101,arthur,cowboy,10000
102,fraklin,robber,50000
103,traver,dopeguy,20000
104,jason,plumber,30000

create table employees (
employees_id int primary key,
name varchar(50),
department varchar(50),
salary int
);

insert into employees value
(01,'singeh','it',10000),
(02,'siva','pm',20000),
(03,'nivash','it',10000),
(04,'murugar','pm',30000);
USE practice_db;

SELECT * FROM employees;

---OUTPUT---
employees_id,name,department,salary
1,singeh,it,10000
2,siva,pm,20000
3,nivash,it,10000
4,murugar,pm,30000

select * from employees where department ='it';

---output---
employees_id,name,department,salary
1,singeh,it,10000
3,nivash,it,10000

select * from employees where salary = 10000;

		
---output---
employees_id,name,department,salary
1,singeh,it,10000
3,nivash,it,10000


#---day one for data analyst--- 

create table Employee (
Employee_ID int primary key,
name varchar(50),
department varchar(50),
salary int,
city varchar(50)
);

insert into Employee value
(101,'singeh','iT',50000,'tirupur'),
(102,'siva','analyst',40000,'cbe'),
(103,'kumar','PM',45000,'tup'),
(104,'taureau','hr',30000,'cbe'),
(105,'pandi','research',40000,'tup');

select * from employee;

#---Output---

Employee_ID,name,department,salary,city
101,singeh,iT,50000,tirupur
102,siva,analyst,40000,cbe
103,kumar,PM,45000,tup
104,taureau,hr,30000,cbe
105,pandi,research,40000,tup

---DAY 02---

SELECT DISTINCT Department
FROM Employees;

---output---

Department
iT
analyst
PM
hr
research


SELECT DISTINCT City
FROM Employees;

---output---

City
tirupur
cbe
tup


SELECT DISTINCT Name
FROM Employees;

---output---

Name
singeh
siva
kumar
taureau
pandi

SELECT DISTINCT Department, City
FROM Employees;


---output---

Department,City
iT,tirupur
analyst,cbe
PM,tup
hr,cbe
research,tup


SELECT COUNT(DISTINCT Department)
FROM Employees;


---output---

"COUNT(DISTINCT Department)"
5


---DAY 3---

SELECT *
FROM Employees;

SELECT Name, Salary
FROM Employees;

SELECT Employee_ID, Department
FROM Employees;

SELECT DISTINCT Department
FROM Employees;

SELECT Name, Department, City
FROM Employees;