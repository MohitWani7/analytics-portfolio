-- Query 1
SELECT SUM(daily_journeys) AS total_journeys FROM tfl.rods;

-- Query 2
SELECT entry_zone, SUM(daily_journeys) AS total_journeys FROM tfl.rods GROUP BY entry_zone ORDER BY entry_zone;

-- Query 3
SELECT time_period, SUM(daily_journeys) AS total_journeys FROM tfl.rods GROUP BY time_period ORDER BY total_journeys DESC;

-- Query 4
SELECT origin_purpose, SUM(daily_journeys) AS total_journeys FROM tfl.rods GROUP BY origin_purpose ORDER BY total_journeys DESC;

-- Query 5
SELECT origin_purpose, destination_purpose, SUM(daily_journeys) AS total_journeys FROM tfl.rods GROUP BY origin_purpose, destination_purpose ORDER BY total_journeys DESC;

-- Query 6
SELECT origin_purpose, time_period, SUM(daily_journeys) AS total_journeys FROM tfl.rods GROUP BY origin_purpose, time_period ORDER BY origin_purpose, total_journeys DESC;

-- Query 7
SELECT origin_purpose, entry_zone, SUM(daily_journeys) AS total_journeys FROM tfl.rods GROUP BY origin_purpose, entry_zone ORDER BY entry_zone, total_journeys DESC;

-- Query 8
SELECT origin_purpose, destination_purpose, time_period, SUM(daily_journeys) AS total_journeys FROM tfl.rods WHERE origin_purpose = 'Tourist' OR destination_purpose = 'Tourist' GROUP BY origin_purpose, destination_purpose, time_period ORDER BY total_journeys DESC;
