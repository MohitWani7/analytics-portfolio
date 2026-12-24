-- Query 1
SELECT
  DATE_TRUNC('month', job_first_upload_complete_datetime) AS job_month,
  COUNT(*) AS total_jobs
FROM hover.jobs
GROUP BY job_month
ORDER BY job_month;

-- Query 2
SELECT
  DATE_PART('month', job_month) AS month_number,
  COUNT(*) AS times_month_appears
FROM (
  SELECT DATE_TRUNC('month', job_first_upload_complete_datetime) AS job_month
  FROM hover.jobs
  GROUP BY job_month
) AS monthly_jobs
GROUP BY month_number
ORDER BY month_number;

-- Query 3
SELECT
  DATE_TRUNC('month', datetime) AS weather_month,
  COUNT(*) AS n_weather_events
FROM hover.weather
GROUP BY weather_month
ORDER BY weather_month;

-- Query 4
SELECT
  DATE_TRUNC('month', datetime) AS weather_month,
  COUNT(*) AS n_weather_events
FROM hover.weather
WHERE datetime >= '2016-09-01'
GROUP BY weather_month
ORDER BY weather_month;

-- Query 5
SELECT
  DATE_TRUNC('month', datetime) AS weather_month,
  COUNT(*) AS n_weather_events
FROM hover.weather
WHERE datetime >= '2016-09-01'
  AND state IN (
    SELECT DISTINCT job_location_region_code
    FROM hover.jobs
  )
GROUP BY weather_month
ORDER BY weather_month;

-- Query 6
SELECT
  j.job_deliverable,
  j.job_location_region_code,
  DATE_TRUNC('week', j.job_first_upload_complete_datetime) AS job_ts,
  w.n_weather_events
FROM hover.jobs AS j
INNER JOIN hover.weekly_weather_events AS w
  ON DATE_TRUNC('week', j.job_first_upload_complete_datetime) = w.weather_ts
  AND j.job_location_region_code = w.state;

-- Query 7
SELECT
  job_location_region_code,
  job_ts,
  COUNT(job_ts) AS total_jobs,
  SUM(n_weather_events) AS total_weather_events
FROM (
  SELECT
    j.job_deliverable,
    j.job_location_region_code,
    DATE_TRUNC('week', j.job_first_upload_complete_datetime) AS job_ts,
    w.n_weather_events
  FROM hover.jobs AS j
  INNER JOIN hover.weekly_weather_events AS w
    ON DATE_TRUNC('week', j.job_first_upload_complete_datetime) = w.weather_ts
    AND j.job_location_region_code = w.state
) AS weekly_jobs_weather
GROUP BY job_location_region_code, job_ts
ORDER BY job_location_region_code;
