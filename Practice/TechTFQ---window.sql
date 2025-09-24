## 1. max salary  earn by employee.
select max(salary),emp_name
from employee;

## 2. max salary  earn by employee in each department.
select max(salary),emp_name
from employee
group by dept_name;


##---------------USING WINDOW FUNCTION-----------------

## 1. max salary  earn by employee.
select *,
max(salary) over()  # over(EMPTY)-- sql will create 1 window for all record ( sbka max value ek rahega)
from employee;


## ## 2. max salary crosponding to each department.
select *,
max(salary) over(partition by dept_name) # over(--)---  alag dept_name ka aalg salary rahega
from employee;

## 1. ---------------row_number--------------

select *,
row_number() over() as rn # 1,2,3,4,5,6,7,8,9,10
from employee;

# number Base on different depatment
select *,
row_number() over(partition by dept_name) as rn  # (Rom_number reset per department) har dept ka alg alg number rahega (admin-1,2,3,4 HR-1,2,3,4,5,6)
from employee;

# Q. Fetch the 1st 2 employee from each dep to join the company.

# jo pahle aaya hai uska emp_id km hoga...

select *,
row_number() over(partition by dept_name order by emp_id) as rn  
from employee;    #---it gives all vaues

select * from (
           select *,
		   row_number() over(partition by dept_name order by emp_id) as rn  
           from employee) x
where x.rn < 3;          # 2-2 employee dega jo phle join hua   

## 2.-------------- RANK ---------------

## Q. Fetch the top 3 employees in each department earing the max salary.

select * from(
      select *,
      rank() over(partition by dept_name order by salary desc) as rnk
	  from employee) as x
where x.rnk < 4;

      
## 3.--------------- LEAD and LAG ---------------            

# Q. Fetch query to display if the salary of an employee is higher,lower or equal to the previous employee

select e.*,
lag(salary) over(partition by dept_name order by emp_id) as prev_emp_salary,
case when e.salary> lag(salary) over(partition by dept_name order by emp_id) then "Higher than previous employee"
     when e.salary< lag(salary) over(partition by dept_name order by emp_id) then "Lower than previous employee"
	 when  e.salary= lag(salary) over(partition by dept_name order by emp_id) then "same as previous employee"
    end sal_range
from employee as e;

#-------------- First_value ---------------------

## Q. Write a query to display the most expensive product under category(corresponding to each record)

select *,
first_value (product_name) over(partition by product_catrgory order by price desc) as most_exp_product
from product;  # first_value (----column that we have to display---)

# -------------- Last_value --------------------------

## Q. Write a query to display the lest expensive product under category(corresponding to each record)

select *,
last_value(product_name) over(partition by product_catrgory order by price asc 
range between unbounded preceding and unbounded following) as least_exp_product
from product;  # last_value(----column that we have to display---)


# ----------------------- Nth_value ---------------

## Q. Write a query to display the second most expensive product under each category.

select *,
nth_value(product_name,2) over(partition by product_catrgory order by price desc 
range between unbounded preceding and unbounded following) as sec_least_exp_product
from product;

## second and last least product
select *,
last_value(product_name) over w  as least_exp_product,
nth_value(product_name,2) over w as second_least_exp_product
from product
window w as (partition by product_catrgory order by price desc 
range between unbounded preceding and unbounded following);

# -------------- NITILE ---------------------------------

## Q. write a query to segregate all the expensive phones mid range phones and the cheaper phones. 

# ntile(number of group in which we divide)
select *,
ntile(3) over(order by price desc) as buckets
from product
where product_catrgory="phone";

select product_name,
case when x.buckets = 1 then "expensive phones"
	 when x.buckets = 2 then "mid range phones"
	 when x.buckets = 3 then "cheaper phones"
     end as phone_category
from ( select *,
	   ntile(3) over(order by price desc) as buckets
       from product
       where product_catrgory="phone" ) as x ; 




