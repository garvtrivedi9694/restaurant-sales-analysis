-- View all records
SELECT * 
FROM restaurant_sales;

-- Total revenue
SELECT SUM(total_bill) AS total_revenue
FROM restaurant_sales;

-- Revenue by day
SELECT day, SUM(total_bill) AS revenue
FROM restaurant_sales
GROUP BY day
ORDER BY revenue DESC;

-- Revenue by time (Lunch vs Dinner)
SELECT time, SUM(total_bill) AS revenue
FROM restaurant_sales
GROUP BY time;

-- Average bill size
SELECT AVG(total_bill) AS avg_bill
FROM restaurant_sales;

-- Average tip
SELECT AVG(tip) AS avg_tip
FROM restaurant_sales;

-- Average tip by day
SELECT day, AVG(tip) AS avg_tip
FROM restaurant_sales
GROUP BY day;

-- Tip by group size
SELECT size, AVG(tip) AS avg_tip
FROM restaurant_sales
GROUP BY size
ORDER BY size;

-- Average tip percentage by day
SELECT 
  day,
  AVG((tip / total_bill) * 100) AS avg_tip_percent
FROM restaurant_sales
GROUP BY day;

-- Top 5 highest bills
SELECT *
FROM restaurant_sales
ORDER BY total_bill DESC
LIMIT 5;
