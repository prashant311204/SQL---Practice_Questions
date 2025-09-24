## ------Date & Time Function---

use sakila;
select * from rental;

select rental_id,rental_date
from rental;

select rental_id,rental_date,
year(rental_date) as rental_year,
month(rental_date) as rental_month,
day(rental_date) as rental_day
from rental;

## create new date / add date
select rental_id,rental_date,
date(date_add(rental_date,interval 5 day)) Target_date
from rental;