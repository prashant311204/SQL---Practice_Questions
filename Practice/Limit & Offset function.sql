use world;
select * from city;

## Limit function---The LIMIT function in SQL is used to restrict the number of TOP rows returned by a query.
select * from city 
limit 10;            ## 10 top rows return by a query.

## OFFSET --- To SKIP rows  (This will skip the first 10 rows and return the next 5 rows)
select * from city
LIMIT 5 OFFSET 10;

select city_name,city_pop from city    ##  return city_name,city_pop columns
order by city_pop  desc                ##  return city_pop desc order
limit 5;                               ##  return  Top 5 rows  from city_pop

## city_pop between 15 to 20 
select city_name,city_pop from city    ##  return city_name,city_pop columns
order by city_pop  desc                ##  return city_pop desc order
limit 5                                ##  return   5 rows  from city_pop
offset 15;                             ##  Skip  Top 15 rows  from city_pop
