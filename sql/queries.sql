insert into customers(email, name, hubspot_id) 
values 
    ('hasan@gmail.com', 'Hasan', 'a'),
    ('hussain@gmail.com', 'Hussain', 'b'),
    ('ali@gmail.com', 'Ali', 'c');

-------------
select * from customers                                 --to get all the customers in the table
-------------

insert into tickets(customer_id, subject, message)
values
    (1, 'Late delivery', 'My order has not arrived.'),
    (2, 'Cancel order', 'I do not want order anymore. kindly cancel it.'),
    (3, 'Refund', 'I want to return the order and get a refund.');

-------------
select * from tickets where status = 'open' order by created_at asc;                 --to get all the tickets in descending order of created_at
-------------

update tickets
set status = 'closed'
where id = 1;

select t.subject, c.name
from tickets t
join customers c on c.id = t.customer_id;