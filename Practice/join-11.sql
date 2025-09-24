use sakila;
select * from film;
select * from customer;

select title,first_name,last_name
from rental
JOIN inventory ON rental.inventory_id = inventory.inventory_id
JOIN film ON inventory.film_id = film.film_id
JOIN customer ON rental.customer_id = customer.customer_id limit 5;

## Q.11 Retrieve the customer names along with the total amount they've spent on rentals.

select CONCAT(c.first_name, ' ', c.last_name) AS customer_name,sum(amount) as total_amount_spent
from customer as c
inner join payment as p 
on c.customer_id = p.customer_id
group by c.first_name, c.last_name;


 

