create database company;
use company;
create table comp_details(
product_ID int  not null,
month_no int not null,
sales_Qty int 
);

insert into comp_details(product_ID,month_no,sales_Qty) value
(101,1,20),
(101,2,24),
(101,3,22),
(102,9,43),
(102,10,47),
(102,12,451);
select * from comp_details;


select * ,
lag(sales_Qty,1,sales_Qty) over(partition by product_ID order by month_no) as prev_sales_Qty
from comp_details;

select * ,
(sales_Qty-prev_sales_Qty) as diff_sales_Qty
from
(
select * ,
lag(sales_Qty,1,sales_Qty) over(partition by product_ID order by month_no) as prev_sales_Qty
from comp_details
)t;
