## 1. Fetch employee who earn more than avg salary of all employees

with average_salary(avg_sal) as 
          (select avg(salary) from employee)  ## create a table temporary of avg_sal
select * 
from employee as e ,  average_salary as av
where e.salary > av. avg_sal;        ## we use avg_sal table
          
## Q 2. Find stores who's sales where better than the avg sales accros all sales. 
 
 # 1. Total sales per store --- Total_sales
 # 2. Find the avg sales  with respect all stotres ----Avg_sales
 # 3. find the stores where  Total_sales > Avg_sales of all stores.
 
 select s.store_id, sum(cost) as Total_sales_per_store
 from sales as s
 group by s.store_id;
 
 
 select avg(Total_sales_per_store) as avg_sales_for_all_stores
 from (select s.store_id, sum(cost) as Total_sales_per_store
         from sales as s
        group by s.store_id) x;
 
 select * 
 from ( select s.store_id, sum(cost) as Total_sales_per_store
       from sales as s
       group by s.store_id) as total_sales
       
join (select avg(Total_sales_per_store) as avg_sales_for_all_stores
        from (select s.store_id, sum(cost) as Total_sales_per_store
		from sales as s
        group by s.store_id) x ) avg_sales
 on total_sales.Total_sales_per_store  >  avg_sales. avg_sales_for_all_stores;
 
 
 # -------- using CTE / WITH CLAUSE------------
 
 with Total_sales( store_id,Total_sales_per_store) as
            (select s.store_id,sum(cost) as Total_sales_per_store
			from sales as s
            group by s.store_id),
       avg_sales(avg_sales_for_all_stores) as 
            (select avg(Total_sales_per_store) as avg_sales_for_all_stores
            from total_sales)
 select * 
 from total_sales as ts
 join avg_sales as av
 on ts.Total_sales_per_store > av.avg_sales_for_all_stores;
       
 
 
 
 
 
 
 
