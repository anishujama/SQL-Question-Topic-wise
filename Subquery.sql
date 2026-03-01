use sampledb
-- find custid where ordernumber = 10100

SELECT 
    *
FROM
    customers
WHERE
    custId = (SELECT 
            custId
        FROM
            orders
        WHERE
            orderNumber = 10100);

-- find customer who spent more than average value

SELECT 
    custId, orderAmount
FROM
    orders
WHERE
    orderAmount > (SELECT 
            AVG(orderAmount)
        FROM
            orders);

-- find products bought in order by customers with gmail address
SELECT 
    productCode
FROM
    orderdetails
WHERE
    orderNumber IN (SELECT 
            orderNumber
        FROM
            orders
        WHERE
            custId IN (SELECT 
                    custId
                FROM
                    customers
                WHERE
                    custEmail LIKE '%gmail.com'));
                    
                    
-- find employee who have the highest salary in their department
SELECT 
    e1.empName, e1.salary, e1.department, d.dept_name
FROM
    employees AS e1
        JOIN
    departments AS d ON d.dept_id = e1.department
WHERE
    e1.salary = (SELECT 
            MAX(e2.salary)
        FROM
            employees AS e2
        WHERE
            e2.department = e1.department);
                    