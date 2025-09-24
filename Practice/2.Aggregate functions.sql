##----------------Aggregate Functions----------
## Aggregate functions in SQL perform a calculation on a set of values and return a single value.
## They are most often used with the GROUP BY clause.
## ------Common Aggregate Functions---COUNT(), SUM(),AVG(),MIN(),MAX()

use world;
select  surfaceArea from country;
select  round((surfaceArea),2) from country;         ##  round(---, X) upto X decimal place tk value dega
select  round(avg(surfaceArea),3) from country;      ##  surfaceArea ka avg value dega upto 3 decimal tk
select count(country_name) from country;             ##  Total number of countrty--239
select count(continent) from country;                ##  Total number of  continent
select count(distinct continent) from country;       ##  Total disctinct continent

## Group by

select  
Continent,               
sum(surfaceArea)/1000000 as Tot_surArea_in_m,
avg(surfaceArea) as Avg_surArea,
avg(LifeExpectancy) as Avg_LifeExpectancy,
avg(country_pop) as Avg_Pop
from country
group by Continent;        ## Group by -----continent wise
