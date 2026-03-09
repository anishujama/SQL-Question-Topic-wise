use sampledb;
create view  highestSalary as
select e1.eId , e1.empName, e1.salary, e1.department
from employees e1
where e1.salary = (
select max(e2.salary)
from employees e2
where e2.department = e1.department);

select * from highestSalary;

SHOW CREATE VIEW highestSalary;
SELECT user, host FROM mysql.user WHERE user = 'user_db1';
create user if not exists 'user_db1'@'localhost' identified by '12345678';

grant select on sampledb.* to 'user_db1'@'localhost';
grant select on sampledb.order_details_view to 'user_db1'@'localhost';


-- syntax
create view view_name as 
select column1,column1
from table_name
where conditions;


-- example
create view ActiveCustomer as
select custId,customerName,custEmail
from customers;

-- show view
select * from ActiveCustomer;

-- drop view
DROP VIEW TopSelledProducts;

-- list view in database
SHOW FULL TABLES WHERE Table_type = 'VIEW';

--  Create a View: Top-selled Products

select * from products;
select * from orderdetails;

create view TopSelledProducts as 
select p.productCode , p.productName , sum(o.quantityOrdered) as total_sold
from products as p
join orderdetails as o on p.productCode = o.productCode 
group by p.productCode,p.productName
order by total_sold desc ;

select * from TopSelledProducts
where total_sold  > 1000
limit 2;








