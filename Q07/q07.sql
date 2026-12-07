SELECT orderlines.ono
FROM orderlines
JOIN products ON products.pid = orderlines.pid
GROUP BY orderlines.ono
HAVING
  COUNT(*) > 3
  AND 1.0 * SUM(LOWER(products.category) = 'electronics') / COUNT(*) >= 0.5
ORDER BY orderlines.ono;
