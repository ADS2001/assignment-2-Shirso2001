DROP VIEW IF EXISTS product_stats;

CREATE VIEW product_stats(pid, name, yearMonth, view_cnt, add_cnt, order_cnt) AS
WITH months AS (
  SELECT DISTINCT
    ol.pid,
    strftime('%Y-%m', o.odate) AS yearMonth
  FROM orderlines AS ol
  JOIN orders     AS o  ON o.ono = ol.ono
  WHERE o.odate >= '2024-10-01'
    AND o.odate  < '2025-10-01'
)
SELECT
  m.pid,
  p.name,
  m.yearMonth,
  (SELECT COUNT(*)
     FROM viewedProduct AS vp
     WHERE vp.pid = m.pid
       AND strftime('%Y-%m', vp.ts) = m.yearMonth) AS view_cnt,
  (SELECT COUNT(*)
     FROM add2cart AS a
     WHERE a.pid = m.pid
       AND strftime('%Y-%m', a.ts) = m.yearMonth) AS add_cnt,
  (SELECT COUNT(DISTINCT ol2.ono)
     FROM orderlines AS ol2
     JOIN orders     AS o2 ON o2.ono = ol2.ono
     WHERE ol2.pid = m.pid
       AND strftime('%Y-%m', o2.odate) = m.yearMonth) AS order_cnt
FROM months AS m
JOIN products AS p ON p.pid = m.pid
;

SELECT * FROM product_stats
ORDER BY pid, yearMonth;
