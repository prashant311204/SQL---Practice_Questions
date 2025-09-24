create database pw;
use pw;

## DDL (Data Definition Language)

create table courses      
(course_id char(6) unique,
course_name varchar(40),
Domain char(20),
student_intake int check(student_intake >0),
Mode_of_delivery varchar(20) Not null,
Faculty varchar (40) default ("prashant"));

select * from courses;

Alter table courses change column Mode_of_delivery Delivery_mode varchar(20);
Alter table courses drop column Faculty;
Alter table courses add column Faculty varchar(30);

drop database pw;   
 drop table courses;

Alter table courses rename to course_details;
Alter table  course_details rename to courses

## DML (Data Manipulation Language)

select * from courses;

insert into courses values
("DS1001","Full stack Data science","Data science",60,"live","Saurabh"),
("ML1002","Full stack Machine Learning","Machine Learning",60,"offline","Ajay");

insert into courses(course_id,course_name,Domain,student_intake,Delivery_mode)values   ##Faculty name null dega
("DS1001","Full stack Data science","Data science",60,"live"),
("ML1002","Full stack Machine Learning","Machine Learning",60,"offline");

select * from courses; 

SET SQL_SAFE_UPDATES=0;

update courses
set student_intake =100
where course_id="ML1002";

delete from courses
where courses_id="DS1001";

create database employees;
use employees;
create table empl(
 emp_id int primary key,
 emp_name VARCHAR(100) null,
 age int  check (age >18),
 email VARCHAR(100)  unique,
 salary float default 30000
);

use world;

## city table
select * from city;  ## all columns of the city table
select Name,countrycode from city; ## particular columns ka naam dega(Name,countrycode)

alter table city change column Name city_name char(35);
alter table city change column countrycode city_code char(3);
alter table city change column population city_pop int;

## country table
select * from country;   ## all columns of the country table
alter table country change column Name country_name char(52);
alter table country change column population country_pop int;

## create new column
select country_name,country_pop,country_pop/1000000 as country_pop_in_m from country;
select gnp,gnp/country_pop as  per_cap_gnp from country;
select * from country;

## where table_name=" row_name"   -------- Row wise selecting
select * from country
where continent="Asia";

select * from country
where IndepYear="1947";

## order by --- clause in SQL is used to sort the result set by one or more columns.
select gnp,gnp/country_pop as  per_cap_gnp from country order by GNP desc;

