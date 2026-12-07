SELECT
  customers.cid,
  customers.name,
  1.0 *
  (SELECT COUNT(*)
     FROM (SELECT DISTINCT checkout.sessionNo
           FROM checkout
           WHERE checkout.cid = customers.cid)
  )
  /
  (SELECT COUNT(*)
     FROM (SELECT DISTINCT add2cart.sessionNo
           FROM add2cart
           WHERE add2cart.cid = customers.cid)
  ) AS conversion_rate
FROM customers
ORDER BY customers.cid;