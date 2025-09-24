## -------- TECH TFQ -----
##------------- J O I N -----------------

## Q.1 fetch employee name and department name  they belog to.
#-----INNER JOIN / JOIN----
select e.emp_name,d.dept_name
from employee as e
inner join department as d
on e.dept_id=d.dept_id;

## Q.2 Fetch all employee name and department name they belog to.
#----LEFT JOIN----
select e.emp_name,d.dept_name
from employee as e
left join department as d
on e.dept_id=d.dept_id;

#----RIGHT JOIN----
select e.emp_name,d.dept_name
from employee as e
right join department as d
on e.dept_id=d.dept_id;


## Q.3 Fetch ALL employee name,ALL manager,projects and department name they work on.
# ---MIX---

select e.emp_name,m.manager_name,d.dept_name,p.project_name
from employee as e
left join department as d on  e.dept_id=d.dept_id
right join manager as m on e.manager_id=m.manager_id
left join projects as p on e.emp_id=p.proj_team_id;

## Q.4 
#-------FULL OUTER JOIN / FULL JOIN---
select e.emp_name,d.dept_name
from employee as e
full join department as d
on e.dept_id=d.dept_id;


##Q.5 USE WHEN TO TABLES ARE NOT JOIN (THEY DONOT HAVE SAME COLUMNS)
#---------- CROSS JOIN RETURN CARTESIAN PRODUCT-----------------

select e.emp_name,d.dept_name
from employee as e                      ## COMBINATION 6*4=24
cross join department as d
;

## Q.6  Write a query to fetch the employee name and their corresponding department name.
# Also make sure to display the company name and company location corresponding to each employee

select e.emp_name,d.dept_name, c.comp_name,c.comp_location
from employee as e
right join department as d
on e.dept_id=d.dept_id
cross join company as  c;

## Q.7
#---------------NATURAL JOIN----------
select e.emp_name,d.dept_name
from employee as e                     
natural join department as d;

## Q.8 writea query to fetch child name and their age corresponding to their parent name and parent age
#----------------------SELF JOIN--------------

select child.name,child.age,parent.name,parent.age
from family as child                   
join family as parent
on child.parent_id=parent.member_id;

##  child with no parent name
select child.name,child.age,parent.name,parent.age
from family as child                   
left join family as parent
on child.parent_id=parent.member_id;
