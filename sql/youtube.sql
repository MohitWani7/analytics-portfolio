-- Query 1
SELECT
  title,
  channel_title,
  views,
  likes,
  dislikes,
  comment_count
FROM youtube.trending;

-- Query 2
SELECT 
    title, 
    channel_title, 
    views, 
    likes, 
    dislikes, 
    comment_count
FROM youtube.trending
ORDER BY likes DESC
LIMIT 1;

-- Query 3
SELECT
  title,
  channel_title,
  views,
  likes,
  dislikes,
  comment_count
FROM youtube.trending
ORDER BY dislikes DESC
LIMIT 1;

-- Query 4
SELECT
  title,
  channel_title,
  views,
  likes,
  dislikes,
  comment_count
FROM youtube.trending
ORDER BY comment_count DESC
LIMIT 1;

-- Query 5
SELECT
  title,
  channel_title,
  comment_count
FROM youtube.trending
ORDER BY comment_count DESC
LIMIT 10;

-- Query 6
SELECT
  title,
  channel_title,
  comment_count
FROM youtube.trending
ORDER BY comment_count DESC
LIMIT 1 OFFSET 99;

-- Query 7
SELECT
  title,
  channel_title,
  comment_count
FROM youtube.trending
ORDER BY comment_count DESC
LIMIT 1 OFFSET 999;

-- Query 8
SELECT
  title,
  likes
FROM youtube.trending
ORDER BY likes DESC
LIMIT 1 OFFSET 9;

-- Query 9
SELECT
  title,
  likes
FROM youtube.trending
ORDER BY likes DESC
LIMIT 1 OFFSET 99;

-- Query 10
SELECT
  title,
  likes
FROM youtube.trending
ORDER BY likes DESC
LIMIT 1 OFFSET 999;

-- Query 11
SELECT
  title,
  dislikes
FROM youtube.trending
ORDER BY dislikes DESC
LIMIT 1 OFFSET 9;

-- Query 12
SELECT
  title,
  dislikes
FROM youtube.trending
ORDER BY dislikes DESC
LIMIT 1 OFFSET 99;

-- Query 13
SELECT
  title,
  dislikes
FROM youtube.trending
ORDER BY dislikes DESC
LIMIT 1 OFFSET 999;

-- Query 14
SELECT
  title,
  views
FROM youtube.trending
ORDER BY views DESC
LIMIT 1 OFFSET 9;

-- Query 15
SELECT
  title,
  views
FROM youtube.trending
ORDER BY views DESC
LIMIT 1 OFFSET 99;

-- Query 16
SELECT
  title,
  views
FROM youtube.trending
ORDER BY views DESC
LIMIT 1 OFFSET 999;
