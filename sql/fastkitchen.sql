-- Query 1
SELECT ROUND(AVG(total), 2) AS avg_total
FROM fastkitchen.orders;

-- Query 2
SELECT order_type,
  COUNT(*) AS num_orders,
  ROUND(AVG(subtotal), 2) AS avg_subtotal,
  ROUND(AVG(tip), 2) AS avg_tip,
  ROUND(AVG(total), 2) AS avg_total
FROM fastkitchen.orders
GROUP BY order_type
ORDER BY avg_total DESC;

-- Query 3
SELECT COUNT(*) AS registered_orders
FROM fastkitchen.orders
WHERE user_id IS NOT NULL;

-- Query 4
SELECT COUNT(*) AS guest_orders
FROM fastkitchen.orders
WHERE user_id IS NULL;

-- Query 5
SELECT city, COUNT(*) AS num_users
FROM fastkitchen.users
GROUP BY city
ORDER BY num_users DESC;

-- Query 6
SELECT city, zip, COUNT(*) AS num_users
FROM fastkitchen.users
GROUP BY city, zip
ORDER BY city, num_users DESC;

-- Query 7
SELECT *
FROM fastkitchen.orders AS o
LEFT JOIN fastkitchen.users AS u
  ON o.user_id = u.user_id;

-- Query 8
SELECT o.user_id, u.zip, u.city,
  ROUND(SUM(o.total), 2) AS total_spent
FROM fastkitchen.orders AS o
LEFT JOIN fastkitchen.users AS u
  ON o.user_id = u.user_id
WHERE o.user_id IS NOT NULL
GROUP BY o.user_id, u.zip, u.city
ORDER BY total_spent DESC
LIMIT 5;

-- Query 9
SELECT u.zip,
  COUNT(*) AS num_orders,
  ROUND(AVG(o.total), 2) AS avg_total
FROM fastkitchen.orders AS o
LEFT JOIN fastkitchen.users AS u
  ON o.user_id = u.user_id
GROUP BY u.zip
ORDER BY avg_total DESC;
