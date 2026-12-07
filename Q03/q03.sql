SELECT DISTINCT a1.cid
FROM add2cart AS a1
JOIN add2cart AS a2
  ON a2.cid = a1.cid AND a2.ts > a1.ts
JOIN add2cart AS a3
  ON a3.cid = a1.cid AND a3.ts > a2.ts
WHERE a1.ts >= datetime('now','-30 days')
  AND a2.ts >= datetime('now','-30 days')
  AND a3.ts >= datetime('now','-30 days')

EXCEPT

SELECT DISTINCT os.cid
FROM orderSessions AS os
JOIN orders AS o
  ON o.ono = os.ono
WHERE o.odate >= datetime('now','-30 days');