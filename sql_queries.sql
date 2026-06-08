-- ====================================================================
-- APEXPLANET DATA ANALYTICS INTERNSHIP - TASK 2
-- SQL Scripts for Business Intelligence Questions
-- ====================================================================

-- Question 1: What are the top 5 products by revenue in the last 6 months?
-- Objective: Identify high-performing inventory assets using aggregation and filtering.
SELECT 
    p.product_id,
    p.product_name,
    SUM(o.quantity * o.unit_price) AS total_revenue
FROM orders o
JOIN products p ON o.product_id = p.product_id
WHERE o.order_date >= DATE_SUB(CURDATE(), INTERVAL 6 MONTH)
GROUP BY p.product_id, p.product_name
ORDER BY total_revenue DESC
LIMIT 5;


-- Question 2: What is the monthly user acquisition trend?
-- Objective: Track growth patterns and seasonal registration behaviors.
SELECT 
    DATE_FORMAT(registration_date, '%Y-%m') AS acquisition_month,
    COUNT(user_id) AS new_users_count
FROM users
GROUP BY DATE_FORMAT(registration_date, '%Y-%m')
ORDER BY acquisition_month ASC;


-- Question 3: Which customer segments yield the highest average order value (AOV)?
-- Objective: Evaluate demographic value profiles via multi-table joins.
SELECT 
    c.customer_segment,
    COUNT(o.order_id) AS total_orders,
    ROUND(AVG(o.total_order_amount), 2) AS average_order_value
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
GROUP BY c.customer_segment
ORDER BY average_order_value DESC;


-- Question 4: Identify regions where marketing spend does not correlate with optimal sales.
-- Objective: Spot underperforming regional campaigns using conditional filters.
SELECT 
    m.region,
    SUM(m.marketing_spend) AS total_spent,
    SUM(s.sales_amount) AS total_sales,
    ROUND(SUM(s.sales_amount) / SUM(m.marketing_spend), 2) AS ROI_Ratio
FROM marketing_data m
LEFT JOIN regional_sales s ON m.region = s.region AND m.campaign_month = s.sales_month
GROUP BY m.region
HAVING total_spent > 5000
ORDER BY ROI_Ratio ASC;


-- Question 5: Find repeat customers who have made more than 3 distinct purchases.
-- Objective: Provide data for targeted customer loyalty workflows.
SELECT 
    customer_id,
    COUNT(order_id) AS purchase_frequency,
    SUM(total_order_amount) AS customer_lifetime_value
FROM orders
GROUP BY customer_id
HAVING purchase_frequency > 3
ORDER BY customer_lifetime_value DESC;