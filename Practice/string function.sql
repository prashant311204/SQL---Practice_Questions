##---------------String functions-----------
##used to perform operations on string(text)data such as modifying, extracting, or searching within strings.
##--Common String Functions-LENGTH()/LEN(),REPLACE(),CONCAT(),LEFT(),RIGHT(),REVERSE(),SUBSTRING() SUBSTR()

use sakila;
select * from actor;

## concat ---------concat(A,"space",B)---A B
select actor_id,first_name,last_name ,concat(first_name," ",last_name) as full_name 
from actor;

## substring------Extracts part of a string
select actor_id,first_name,last_name,substring(first_name,1,3)   ##(column_name,start,kitna number)
from actor;                ##---1 se start hoga 3 tak jayega
select actor_id,first_name,last_name,substring(first_name,3,3)   ##(column_name,start,kitna number)
from actor;               ##---3 se start hoga aur 3 number aage jayega

## length ------- Returns length of a string
select first_name ,length(first_name) from actor;

## UPPER()------Converts string to uppercase	UPPER('sql') → 'SQL'

select * from address;
select district ,upper(district) as district_upper from address;

## left()----------- Returns leftmost characters	LEFT('Database', 4) → 'Data'
select district ,left(district,3) from address;       ## left se 3 character dega

## RIGHT()-------Returns rightmost characters	RIGHT('Database', 4) → 'base'
select district ,right(district,4) from address;       ## right se 4 character dega

## REVERSE()	Reverses a string	REVERSE('SQL') → 'LQS'

## REPLACE()	Replaces substring in string	REPLACE('abcabc', 'a', 'x') → 'xbcxbc'

## TRIM()	Removes spaces from both ends	TRIM(' SQL ') → 'SQL'
 