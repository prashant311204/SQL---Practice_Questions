use class;
create table std_id(
ID int primary key,
Name varchar(50) ,
dept varchar(50),
marks int 
);

insert into std_id(ID,Name,dept,marks) value
(1,"Abhishek","CSE",74),
(2,"Raj","CSE",81),
(3,"Pratik","CSE",74),
(4,"Kumar","EE",87);

select * from std_id;

select *,
rank() over(partition by dept order by marks ) as rnk,
dense_rank() over(partition by dept  order by marks desc) as drnk
from std_id;