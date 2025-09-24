create view rental_summary as 
select rental_id,rental_date,
year(rental_date) as rental_year,
month(rental_date) as rental_month,
day(rental_date) as rental_day
from rental;