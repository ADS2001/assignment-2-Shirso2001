SELECT DISTINCT customers.cid, customers.name
FROM customers
JOIN viewedProduct ON viewedProduct.cid = customers.cid

UNION

SELECT DISTINCT customers.cid, customers.name
FROM customers
JOIN add2cart ON add2cart.cid = customers.cid

EXCEPT

SELECT DISTINCT customers.cid, customers.name
FROM customers
JOIN payment ON payment.cid = customers.cid;