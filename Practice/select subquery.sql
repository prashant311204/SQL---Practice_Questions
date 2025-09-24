use world;
select * from city;
select* from country;
select* from countrylanguage;

select id,city_name,countrycode,district,city_pop,
(select country_name from country c
where ci.countrycode=c.country_code) as country_name              # ci ----alias/ nickname
from city ci;