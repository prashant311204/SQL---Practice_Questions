##------------ S U B - Q U E R Y ------------------

#-----------SINGLE ROW SUB-QUERY------------------

## Q.1 Find employee who's salary is more than avg salary earned by all employee
# step-1. Find avg salary.
# step-2. filter employee who's salary more than avg salary.

select avg(salary) from employee;

select * from employee
where salary> (select avg(salary) from employee);

#-----------MULTIPLE ROW SUB-QUERY------------------

## Q.2 Find employee who earn the highest salary in each department.

#step-1. Highest salary and group by department.
#step-2. Filter by employee .


select dept_name,max(salary) from employee
group by department ;

select * from employee
where(dept_name,salary) in (select dept_name,max(salary) from employee
                             group by department );


## Q.3 Find deptarment who do not have any employee.
# step.1- department with employee
# step.2- department with no employee


select * from department
where dept_name not in (select distinct dept_name from employee);


#------------COREELATED SUB-QUERY-------------

## Q.4 Find employee in each department who earn more than the avg salary in that department.

select avg(salary) from  employee 
where dept_name="specifi_dept";

select * from employee as e1
where salary > (select avg(salary) from  employee as e2
               where e2.dept_name=e1.dept_name);
               
               
## Q.5 Find deptarment who do not have any employee.

select * from department as d
where not exists (select 1 from employee as e 
                  where e. dept_name = d. dept_name);
                  
#--------------- NESTED SUB-QUERY ------------
 
## Q.6 Find stores who's sales where better than the avg sales accross all stores.
# step.1- Find total sales for each store.
# step.2- Find avg sales for all stores.
# step.3- compare 1 and 2.

select store_name,sum(price) as total_sales
from sales
group by store_name;


select avg(total_sales) from (select store_name,sum(price) as total_sales
                               from sales
                               group by store_name) x;



select * from (select store_name,sum(price) as total_sales
               from sales
			   group by store_name) sales
join (select avg(total_sales) from (select store_name,sum(price) as total_sales
                               from sales
                               group by store_name) x) avg_sales
                     on sales.total_sales > sales.avg_sales;          

 
 ## Method-2 ------------- using WITH CLAUSE---------
 with sales as 
               (select store_name,sum(price) as total_sales
               from sales
			   group by store_name) 
select *  from sales               
join (select avg(total_sales) as sales
	  from sales x)  avg_sales
	  on sales.total_sales > sales.avg_sales;  


