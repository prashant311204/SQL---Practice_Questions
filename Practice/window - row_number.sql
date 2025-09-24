create database cricket_teams;
use cricket_teams;
create table teams(
team_name varchar(50)
);

insert into teams(team_name) value
("India"),
("Pakistan"),
("Australia"),
("Afhanistan");

select * from teams;

select team_name,
row_number() over(order by team_name) as rn
from teams;

with cte as
(
select team_name,
row_number() over(order by team_name) as rn
from teams
)
select t1.team_name as team ,t2.team_name as opponent_team
from cte t1
inner join cte t2
on t1.rn<t2.rn