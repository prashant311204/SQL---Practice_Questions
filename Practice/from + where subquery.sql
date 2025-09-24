use world;
select * from city;
select * from country;
select * from countrylanguage;

select id,city_name,countrycode,district,city_pop,
(select country_name from country c
where ci.countrycode=c.country_code) as country_name              # ci ----alias/ nickname
from city ci;

## 1.....from......
select country_code,country_name,continent
from
(select * from country                                        # phle bracket wala chalega(Subqueries)
where
continent="Asia") as Asian_country;

# 2......where........
#....Q....Fetch the data where population is more than global avg.

## 2.A  ........single row subquery.......

select avg(country_pop)from country;             # country_pop ka avg dega......

select * from country
where country_pop > (select avg(country_pop)from country);   #...phle subquries run hoga...

## 2.B  ........Multi row subquery.......

select * from city
where countrycode in (select country_code from country where continent ="Asia");  ##.. in ...

#....Q...Fetch the details of all city which belong to the continent where "Andorra" country belongs.

select continent from country
where country_name ="Andorra";

select * from city
where countrycode in (select country_code from country 
where continent = (select continent from country           # Task 2
where country_name ="Andorra"));                           # Task 1




