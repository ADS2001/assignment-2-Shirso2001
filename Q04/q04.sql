SELECT DISTINCT a.pid, a.cid, c.name
FROM add2cart AS a
JOIN customers AS c
  ON c.cid = a.cid
WHERE NOT EXISTS (
  SELECT *
  FROM orderSessions AS os
  JOIN orderlines   AS ol ON ol.ono = os.ono
  WHERE os.cid = a.cid
    AND os.sessionNo = a.sessionNo
    AND ol.pid = a.pid
)
ORDER BY a.cid;