## ----Window Functions (also called Analytic Functions)---
## Window functions perform calculations across a set of rows related to the current row, without collapsing rows like aggregate functions do

##  Common Window Functions---RANK(),ROW_NUMBER() , DENSE_RANK() ,

use world;
select * from  city;
select * from country;

##--ROW_NUMBER()-----Assigns a unique number to each row within the partition


select *,         ##   * ----all columns
row_number() over(order by code) as Row_Num_CC     ## same value ko different row_number  dega
from country;


##---RANK()------Gives rank to rows in a partition with gaps

select * ,
rank() over(order by district desc) as dist_rank   ## same value ko same rank dega
from city;

select * ,
rank() over(order by district desc) as dist_rank,   ## same value ko same rank dega
row_number() over(order by district desc) as dist_row_num
from city;

## ----Lag()----Accesses previous row's value	Accesses next row's value

use sakila;
select * from payment;

select payment_id,customer_id,staff_id,amount,payment_date,
lag(amount,2) over (order by amount) as pre_amount
from payment;

##------------Lead----------Accesses next row's value

select payment_id,customer_id,staff_id,amount,payment_date,
lead(amount,1) over (order by amount) as next_amount
from payment;


##--NTILE()-function divides rows into n equal-sized groups (buckets) and assigns a bucket number to each row.

use world;
select country_name,continent,region,surfaceArea,
ntile(4) over (order by surfacearea) as sur_area_in_4_groups
from country;

use world;
select country_name,continent,region,surfaceArea,
ntile(4) over (partition by continent order by surfacearea) as sur_area_in_4_groups
## continent ke 
from country;