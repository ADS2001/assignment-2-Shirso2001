WITH s AS (
  SELECT
    cid,
    sessionNo,
    (julianday(end_time) - julianday(start_time)) * 24.0 * 60.0 AS len_min_f
  FROM sessions
),
act AS (
  SELECT
    cid,
    sessionNo,
    COUNT(*) AS act_cnt
  FROM activities
  GROUP BY cid, sessionNo
),
sess AS (
  SELECT
    s.cid,
    COUNT(*) AS sCnt,
    CAST(AVG(s.len_min_f) AS INTEGER) AS len,
    AVG(CASE WHEN act.act_cnt IS NULL THEN 0 ELSE act.act_cnt END) AS meanCnt
  FROM s
  LEFT JOIN act
    ON act.cid = s.cid AND act.sessionNo = s.sessionNo
  GROUP BY s.cid
),
ord AS (
  SELECT
    os.cid,
    COUNT(DISTINCT os.ono) AS orderCnt
  FROM orderSessions AS os
  GROUP BY os.cid
)
SELECT
  sess.cid,
  sess.sCnt,
  sess.len,
  sess.meanCnt,
  ord.orderCnt
FROM sess
LEFT JOIN ord
  ON ord.cid = sess.cid
ORDER BY sess.cid;