select * from geo;
select * from sales;
select * from people;
select * from products;

select * from products
where Product="Orange Choco";   ## show only Orange Choco------PID-P09

select * from sales
where PID="P09";

## Q.1 sales information with amount and  category of products.

select s.SaleDate,s.PID,pr.pid,s.Amount,pr.Product,pr.Category
from products as pr
inner join sales as s
on pr.pid=s.pid;

## Q.2 sales with sales person name and team.

select s.SPID,p.SPID,p.Salesperson,p.Team
from sales as s
inner join people as p
on p.SPID=s.SPID;

## Q.3 Bar-- category products only.

select s.SaleDate,s.PID,pr.pid,s.Amount,pr.Product,pr.Category
from products as pr
inner join sales as s
on pr.pid=s.pid
where pr.category="bars";

## Q.4 Barr Faughny -- Salesperson only
select * from people
where Salesperson="Barr Faughny";

## Q.5 join bar(products) and barr faughny(people).

# method-1
select s.SaleDate,s.PID,pr.pid,s.Amount,pr.Product,pr.Category
from sales as s
join people as p on p.spid=s.spid and p.Salesperson="barr faughny"
join products as pr on pr.pid=s.pid and pr.Category="bars" ;

# method-2
SELECT s.SaleDate, s.PID, pr.pid, s.Amount, pr.Product, pr.Category
FROM sales AS s
JOIN people AS p ON p.spid = s.spid
JOIN products AS pr ON pr.pid = s.pid
WHERE 
    p.Salesperson = 'barr faughny' AND 
    pr.Category = 'bars';
    
## Q.6 bar(products) and barr faughny(people) ,group by month
select p.Salesperson,p.SPID,pr.Category,pr.PID,s.SPID,s.Amount,s.Customers,s.SaleDate,MONTH(s.SaleDate) AS SaleMonth
from sales as s 
join people as p on p.SPID=s.SPID and  p.Salesperson="Barr faughny"
join products as pr on pr.PID = s.PID and  pr.Category="Bars"
;

## Q.7 ONLY FRO 1 MONTH..
select p.Salesperson,p.SPID,pr.Category,pr.PID,s.SPID,s.Amount,s.Customers,s.SaleDate,MONTH(s.SaleDate) AS SaleMonth
from sales as s 
join people as p on p.SPID=s.SPID and  p.Salesperson="Barr faughny"
join products as pr on pr.PID = s.PID and  pr.Category="Bars"
where MONTH(s.SaleDate)=1;

## Q.8 Lef join.
select s.SPID,s.PID,s.SaleDate,s.Amount,s.Customers,pr.PID,pr.Product,pr.Category
from products as pr 
left join sales as s
on s.PID=pr.PID;

## Q.9 Anti join
SELECT pr.PID, pr.Product, pr.Category,s.PID,s.Amount,s.SaleDate
FROM products AS pr
LEFT JOIN sales AS s ON pr.PID = s.PID
WHERE s.PID IS NULL;

