-- Query 1
SELECT COUNT(*) AS total_users
FROM game_jet.users;

-- Query 2
SELECT COUNT(DISTINCT udid) AS users_with_sessions
FROM game_jet.sessions;

-- Query 3
SELECT udid, COUNT(*) AS num_sessions
FROM game_jet.sessions
GROUP BY udid
ORDER BY num_sessions DESC;

-- Query 4
SELECT udid, COUNT(*) AS num_sessions
FROM game_jet.sessions
GROUP BY udid
HAVING COUNT(*) > 32.1
ORDER BY num_sessions DESC;

-- Query 5
SELECT COUNT(DISTINCT udid) AS paying_users
FROM game_jet.iaps;

-- Query 6
SELECT u.udid, SUM(i.rev) AS total_spent
FROM game_jet.users u
LEFT JOIN game_jet.iaps i
ON u.udid = i.udid
GROUP BY u.udid;

-- Query 7
SELECT u.udid,
    SUM(i.rev) AS total_spent,
    CASE
        WHEN SUM(i.rev) IS NULL THEN 'free player'
        WHEN SUM(i.rev) < 2000 THEN 'minnow'
        WHEN SUM(i.rev) < 10000 THEN 'dolphin'
        ELSE 'whale'
    END AS persona
FROM game_jet.users u
LEFT JOIN game_jet.iaps i
ON u.udid = i.udid
GROUP BY u.udid;

-- Query 8
WITH user_spend AS (
    SELECT u.udid,
        SUM(i.rev) AS total_spent,
        CASE
            WHEN SUM(i.rev) IS NULL THEN 'free player'
            WHEN SUM(i.rev) < 2000 THEN 'minnow'
            WHEN SUM(i.rev) < 10000 THEN 'dolphin'
            ELSE 'whale'
        END AS persona
    FROM game_jet.users u
    LEFT JOIN game_jet.iaps i
    ON u.udid = i.udid
    GROUP BY u.udid
)
SELECT persona, COUNT(*) AS num_users
FROM user_spend
GROUP BY persona
ORDER BY num_users DESC;

-- Query 9
WITH user_spend AS (
    SELECT u.udid,
        SUM(i.rev) AS total_spent,
        CASE
            WHEN SUM(i.rev) IS NULL THEN 'free player'
            WHEN SUM(i.rev) < 2000 THEN 'minnow'
            WHEN SUM(i.rev) < 10000 THEN 'dolphin'
            ELSE 'whale'
        END AS persona
    FROM game_jet.users u
    LEFT JOIN game_jet.iaps i
    ON u.udid = i.udid
    GROUP BY u.udid
)
SELECT persona, SUM(total_spent) AS total_revenue
FROM user_spend
WHERE persona <> 'free player'
GROUP BY persona
ORDER BY total_revenue DESC;

-- Query 10
WITH purchase_days AS (
    SELECT u.udid,
        i.date - u.install_date AS days_since_install
    FROM game_jet.users u
    JOIN game_jet.iaps i
    ON u.udid = i.udid
),
first_purchase AS (
    SELECT udid,
        MIN(days_since_install) AS days_to_first_purchase
    FROM purchase_days
    GROUP BY udid
)
SELECT days_to_first_purchase, COUNT(*) AS num_users
FROM first_purchase
GROUP BY days_to_first_purchase
ORDER BY days_to_first_purchase;

-- Query 11
SELECT u.udid,
    MIN(i.date - u.install_date) AS days_to_first_purchase
FROM game_jet.users u
JOIN game_jet.iaps i
ON u.udid = i.udid
GROUP BY u.udid
HAVING MIN(i.date - u.install_date) = 0;
