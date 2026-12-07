WITH unpaid_sessions AS (
  SELECT DISTINCT cid, sessionNo
  FROM add2cart
  EXCEPT
  SELECT DISTINCT cid, sessionNo
  FROM payment
)
SELECT
  a.pid,
  p.name,
  COUNT(*) AS abandoned_count
FROM add2cart AS a
JOIN unpaid_sessions AS u ON u.cid = a.cid AND u.sessionNo = a.sessionNo
JOIN products AS p ON p.pid = a.pid
GROUP BY a.pid, p.name
ORDER BY abandoned_count DESC, a.pid
LIMIT 5;