#.........DDL........

create database class;
use class;

## 1.............CREATE TABLE.........

create table student(
reg_no int unsigned,
roll_no int unsigned,
name varchar(100),
email varchar(100),
address text,
dob date
);

select * from student;   

# 2........ALTER........

alter table student add id int unsigned;                           #.....add column id.....
alter table student_details change column roll_no  roll_no varchar(20);    #....change column name roll_no to roll_no varchar(20) 
alter table student_details add college_name varchar(50);         # add column college name


# 3........DROP........

alter table student drop column id;                #..... drop column id......
alter table student_details drop column college_name;  
alter table student_details drop column reg_no;  


# 4........RENAME........

alter table student rename to student_details;      #......Rename Table name...

select * from student_details;

#...........DML..............

#..........INSERT............
USE class;

INSERT INTO student_details (`reg_no`,`roll_no`, `name`, `email`, `address`, `dob`)
VALUES ('23ai17', 'Prashant', 'prashant@gmail.com', 'Nalanda', '2004-12-31');

select * from student_details;


select * from people;
select * from products;
select * from sales;

select pr.pid,s.pid,pr.Product ,pr.Category,s.amount,s.Customers,s.SaleDate
from products as pr
join sales as s 
on pr.pid = s.pid
where Product="Orange Choco";

select p.spid,s.spid,p.Salesperson,p.Team,p.Location,s.Amount
from people as p
join sales as s 
on p.spid = s.spid;

select pr.pid,s.pid,pr.Product ,pr.Category,s.amount,s.Customers,s.SaleDate
from products as pr
join sales as s 
on pr.pid = s.pid
where category="bars"
and Product="Orange Choco";

## Bars and Barr Faughny
select pr.category,p.salesperson,p.team,p.location,pr.Product,pr.Cost_per_box
from sales as s
join products as pr on pr.pid = s.pid
join people as p on p.spid=s.spid
where Salesperson = "Barr Faughny"
and Category="bars"
;

## Find Month_No
select *,month(saleDate) as Month_No,year(saleDate) as year_no from sales;

## Method -2 
## select * ,format(saledate,'MMM yy') as month from sales; ------?????? WRONG---------

## Bars ,Barr Faughny, group by month
select pr.category,p.salesperson,p.team,p.location,pr.Product,pr.Cost_per_box,month(saleDate) as Month_No
from sales as s
join products as pr on pr.pid = s.pid
join people as p on p.spid=s.spid
where Salesperson = "Barr Faughny"
and Category="bars"
group by Month_No;
