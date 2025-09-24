use world;
select * from country;
select country_name,Continent,country_pop from country
order by Continent desc;

select avg(country_pop)from country
where Continent="south America";

with continent_level_data as 
(select continent,round(avg (country_pop),0) as Avg_pop
from country
group by continent)
select country_name,c.Continent,country_pop,avg_pop
from country c join continent_level_data 
on continent_level_data.continent= c.Continent
where country_pop > Avg_pop;