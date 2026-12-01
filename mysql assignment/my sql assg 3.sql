create database assignment;
use assignment;
-- 1.aggregate
create table student (
    student_id int primary key,
    student_name varchar(50),
    department varchar(50),
    mark int
);

insert into student values
(1,"arun", "cse", 85),
(2,"priya", "it", 90),
(3, "rahul","ece", 75),
(4, "nisha", "cse", 95),
(5,"kavin", "it", 80);
select sum(mark) from student;
select avg(mark) from student;
select max(mark) from student;
select min(mark) from student;
select count(*) from student;

-- 2.filtering
use assignment;
create table employee (
    emp_id int primary key,
    emp_name varchar(50),
    salary double,
    department varchar(50),
    age int
);
insert into employee values
(1, "arun", 35000, "it", 25),
(2, "priya", 28000, "hr", 23),
(3, "rahul", 45000, "it", 29),
(4, "nisha", 32000, "finance", 31),
(5, "kavin", 40000, "hr", 27);
select * from employee where salary > 30000;
select * from employee where department = 'it';
select * from employee where age between 22 and 30;

-- 3.operators
use assignment;
create table product (
    product_id int primary key,
    product_name varchar(50),
    price double,
    category varchar(50)
);
insert into product values
(1, "laptop", 55000, "electronics"),
(2, "mobile", 25000, "electronics"),
(3, "chair", 3000, "furniture"),
(4, "table", 7000, "furniture"),
(5, "headphones", 2000, "electronics");
select * from product
where price > 5000 and category = 'electronics';

select * from product
where category = 'furniture' or price < 3000;

select * from product
where not category = 'electronics';

select * from product
where category in ('electronics', 'furniture');

select * from product
where price between 2000 and 30000;

select * from product
where product_name like 'l%';

-- 4.window functions
use assignment;
-- row num
select *,row_number() over(partition by department
order by salary desc) as `row num` from employee;
-- rank
select*,rank()over (partition by department 
order by salary desc) as `employee rank` from employee;
-- dense rank
select*, dense_rank() over(partition by department
order by salary desc) as `dense rank` from employee;

-- 5. window & aggreagte functions
use assignment;
create table sales (
    sales_id int primary key,
    employee_name varchar(50),
    department varchar(50),
    sales_amount double,
    sales_date date
);
insert into sales values
(1,"arun", "it", 10000, "2026-11-01"),
(2,"priya","hr", 15000, "2026-11-02"),
(3,"arun", "it", 12000, "2026-11-03"),
(4,"rahul", "hr", 8000, "2026-11-04"),
(5,"priya","hr", 10000, "2026-11-05"),
(6,"arun", "it", 5000, "2026-11-06");

select *,sum(sales_amount) over(partition by
 employee_name) as `total sales` from sales;

select *,sum(sales_amount) over(partition by 
department) as `department total` from sales;

select *,sum(sales_amount) over(order by sales_date) as `running total`
from sales;

select employee_name, sum(sales_amount) as `total sales` from sales
group by employee_name;

select department, sum(sales_amount) as `department total` from sales
group by department;
