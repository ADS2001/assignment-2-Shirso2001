SELECT
  ps.yearMonth,
  ps.pid,
  ps.name,
  (ps.view_cnt + ps.add_cnt + 3 * ps.order_cnt) AS hotness
FROM product_stats AS ps
WHERE (
  SELECT COUNT(*)
  FROM product_stats AS ps2
  WHERE ps2.yearMonth = ps.yearMonth
    AND (ps2.view_cnt + ps2.add_cnt + 3 * ps2.order_cnt)
        > (ps.view_cnt + ps.add_cnt + 3 * ps.order_cnt)
) < 3
ORDER BY ps.yearMonth, hotness DESC, ps.pid;