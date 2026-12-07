SELECT DISTINCT customers.cid, customers.name, customers.email
FROM customers
JOIN orderSessions ON customers.cid = orderSessions.cid
JOIN orders ON orderSessions.ono = orders.ono
JOIN orderlines ON orders.ono = orderlines.ono
JOIN products ON orderlines.pid = products.pid
WHERE products.category = 'Electronics'AND orders.shipping_address LIKE '%Edmonton%';
