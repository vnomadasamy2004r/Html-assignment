-- 1.student registeration system
use college;
create table student2 (
    student_id int primary key,
    student_name varchar(50) not null,
    email varchar(100) not null,
    age int
);

insert into student2 values
(1,"arun", "arun@gmail.com", 21),
(2, "priya","priya@gmail.com", 22),
(3, "kavin","kavin@gmail.com", 20),
(4, "divya", "divya@gmail.com", 23),
(5, "rahul", "rahul@gmail.com", 21);

select * from student2;
insert into student2 values
(1, "vijay", "vijay@gmail.com", 22);
insert into student2 values
(6, null, "abc@gmail.com", 20);
insert into student2 values
(7, "ravi", null, 21);

-- 2.employee management
create table employee2 (
    employee_id int primary key,
    employee_name varchar(50),
    email varchar(100) unique,
    phone varchar(15) unique
);

insert into employee2 values
(1, "arun", "arun@gmail.com", 9876543210),
(2, "priya", "priya@gmail.com", 9876543211),
(3, "kavin", "kavin@gmail.com", 9876543212),
(4, "divya", "divya@gmail.com", 9876543213),
(5, "rahul", "rahul@gmail.com", 9876543214);

insert into employee2 values
(6, "vijay", "arun@gmail.com", 9876543215);
insert into employee2 values
(7, "ravi", "ravi@gmail.com", 9876543210);
select * from employee2;

-- 3.product
create table product2 (
    product_id int primary key,
    product_name varchar(50),
    price int check (price > 0),
    quantity int check (quantity >= 0)
);

insert into product2 values
(1, "laptop", 45000, 10),
(2, "mobile", 15000, 20),
(3, "keyboard", 800, 15),
(4, "mouse", 500, 25),
(5, "headphones", 1200, 12);

insert into product2 values
(6, "tablet", -5000, 10);
insert into product2 values
(7, "monitor", 0, 5);
insert into product2 values
(8, "speaker", 2000, -5);
select * from product2;