-- Question 1
-- Retrieve employees’ first name, last name, email, and their office code 
-- by joining employees with offices using INNER JOIN.
SELECT 
    e.firstName,
    e.lastName,
    e.email,
    o.officeCode
FROM employees AS e
INNER JOIN offices AS o
    ON e.officeCode = o.officeCode;

-- Question 2 
-- Retrieve product name, vendor, and product line 
-- using LEFT JOIN between products and productlines.
SELECT 
    p.productName,
    p.productVendor,
    pl.productLine
FROM products AS p
LEFT JOIN productlines AS pl
    ON p.productLine = pl.productLine;

-- Question 3 
-- Retrieve order details for the first 10 orders 
-- using RIGHT JOIN between customers and orders.
SELECT 
    o.orderDate,
    o.shippedDate,
    o.status,
    c.customerNumber
FROM customers AS c
RIGHT JOIN orders AS o
    ON c.customerNumber = o.customerNumber
LIMIT 10;
