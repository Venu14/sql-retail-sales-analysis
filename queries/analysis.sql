-- Total Revenue
SELECT SUM(amount) AS total_revenue 
FROM sales_data;

-- Revenue by Category
SELECT category, SUM(amount) AS revenue
FROM sales_data
GROUP BY category;

-- Top Customers
SELECT customer_id, SUM(amount) AS total_spent
FROM sales_data
GROUP BY customer_id
ORDER BY total_spent DESC;

-- Monthly Revenue
SELECT DATE_FORMAT(order_date, '%Y-%m') AS month,
       SUM(amount) AS revenue
FROM sales_data
GROUP BY month;

-- Ranking Customers (Window Function)
SELECT customer_id,
       SUM(amount) AS total_spent,
       RANK() OVER (ORDER BY SUM(amount) DESC) AS rank_num
FROM sales_data
GROUP BY customer_id;

-- Month-over-Month Growth (LAG)
SELECT DATE_FORMAT(order_date, '%Y-%m') AS month,
       SUM(amount) AS revenue,
       LAG(SUM(amount)) OVER (ORDER BY DATE_FORMAT(order_date, '%Y-%m')) AS prev_month
FROM sales_data
GROUP BY month;
