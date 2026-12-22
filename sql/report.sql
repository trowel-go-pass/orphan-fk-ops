-- retention cohorts
SELECT
  date(created_at) AS day,
  count(*) AS total
FROM events
WHERE created_at >= date('now', '-33 days')
GROUP BY 1
ORDER BY 1 DESC;