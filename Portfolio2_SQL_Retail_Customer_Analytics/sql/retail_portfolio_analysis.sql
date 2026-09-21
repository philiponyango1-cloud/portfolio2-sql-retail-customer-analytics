-- ============================================================
-- PORTFOLIO 2: SQL RETAIL SALES & CUSTOMER ANALYTICS
-- PostgreSQL / pgAdmin
-- Database: retail_portfolio
-- Author: Dr. Philip O. Onyango, PhD
-- ============================================================

-- SECTION A: CORE BUSINESS KPIs

-- Q1. Total Revenue
SELECT ROUND(SUM(order_net_sales_kes), 2) AS total_revenue_kes
FROM orders
WHERE order_status <> 'Cancelled';

-- Q2. Total Valid Orders
SELECT COUNT(*) AS total_orders
FROM orders
WHERE order_status <> 'Cancelled';

-- Q3. Average Order Value
SELECT ROUND(AVG(order_net_sales_kes), 2) AS average_order_value_kes
FROM orders
WHERE order_status <> 'Cancelled';

-- Q4. Sales by Product Category
SELECT p.category, ROUND(SUM(oi.line_net_sales_kes), 2) AS total_sales_kes
FROM order_items oi
JOIN orders o ON oi.order_id = o.order_id
JOIN products p ON oi.product_id = p.product_id
WHERE o.order_status <> 'Cancelled'
GROUP BY p.category
ORDER BY total_sales_kes DESC;

-- Q5. Sales by Region
SELECT c.region, ROUND(SUM(o.order_net_sales_kes), 2) AS total_sales_kes
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
WHERE o.order_status <> 'Cancelled'
GROUP BY c.region
ORDER BY total_sales_kes DESC;

-- Q6. Sales by Channel
SELECT sales_channel, ROUND(SUM(order_net_sales_kes), 2) AS total_sales_kes
FROM orders
WHERE order_status <> 'Cancelled'
GROUP BY sales_channel
ORDER BY total_sales_kes DESC;

-- SECTION B: CUSTOMER & PRODUCT ANALYSIS

-- Q7. Top 10 Customers
SELECT c.customer_name, ROUND(SUM(o.order_net_sales_kes), 2) AS total_sales_kes
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
WHERE o.order_status <> 'Cancelled'
GROUP BY c.customer_id, c.customer_name
ORDER BY total_sales_kes DESC
LIMIT 10;

-- Q8. Top 10 Products
SELECT p.product_name, ROUND(SUM(oi.line_net_sales_kes), 2) AS total_sales_kes
FROM order_items oi
JOIN orders o ON oi.order_id = o.order_id
JOIN products p ON oi.product_id = p.product_id
WHERE o.order_status <> 'Cancelled'
GROUP BY p.product_id, p.product_name
ORDER BY total_sales_kes DESC
LIMIT 10;

-- Q9. Repeat Customers
SELECT c.customer_name, COUNT(o.order_id) AS total_orders,
       ROUND(SUM(o.order_net_sales_kes), 2) AS total_sales_kes
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
WHERE o.order_status <> 'Cancelled'
GROUP BY c.customer_id, c.customer_name
HAVING COUNT(o.order_id) > 1
ORDER BY total_orders DESC, total_sales_kes DESC;

-- Q10. Customer Segment Performance
SELECT c.customer_segment,
       COUNT(DISTINCT o.customer_id) AS customers,
       COUNT(o.order_id) AS total_orders,
       ROUND(SUM(o.order_net_sales_kes), 2) AS total_sales_kes,
       ROUND(AVG(o.order_net_sales_kes), 2) AS average_order_value_kes
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
WHERE o.order_status <> 'Cancelled'
GROUP BY c.customer_segment
ORDER BY total_sales_kes DESC;

-- Q11. Low-Performing Products
SELECT p.product_name, p.category, ROUND(SUM(oi.line_net_sales_kes), 2) AS total_sales_kes
FROM order_items oi
JOIN orders o ON oi.order_id = o.order_id
JOIN products p ON oi.product_id = p.product_id
WHERE o.order_status <> 'Cancelled'
GROUP BY p.product_id, p.product_name, p.category
ORDER BY total_sales_kes ASC
LIMIT 10;

-- SECTION C: ADVANCED SQL

-- Q12. Monthly Sales and Month-over-Month Growth
WITH monthly_sales AS (
    SELECT DATE_TRUNC('month', order_date) AS month,
           SUM(order_net_sales_kes) AS total_sales_kes
    FROM orders
    WHERE order_status <> 'Cancelled'
    GROUP BY DATE_TRUNC('month', order_date)
)
SELECT month,
       ROUND(total_sales_kes, 2) AS total_sales_kes,
       ROUND(LAG(total_sales_kes) OVER (ORDER BY month), 2) AS previous_month_sales_kes,
       ROUND(((total_sales_kes - LAG(total_sales_kes) OVER (ORDER BY month)) /
              NULLIF(LAG(total_sales_kes) OVER (ORDER BY month), 0)) * 100, 2)
       AS month_over_month_growth_pct
FROM monthly_sales
ORDER BY month;

-- Q13. Salesperson Ranking
WITH salesperson_sales AS (
    SELECT s.staff_name, ROUND(SUM(o.order_net_sales_kes), 2) AS total_sales_kes
    FROM orders o
    JOIN sales_staff s ON o.staff_id = s.staff_id
    WHERE o.order_status <> 'Cancelled'
    GROUP BY s.staff_id, s.staff_name
)
SELECT staff_name, total_sales_kes,
       RANK() OVER (ORDER BY total_sales_kes DESC) AS sales_rank
FROM salesperson_sales
ORDER BY sales_rank;

-- Q14. Running Total of Sales
SELECT month,
       ROUND(monthly_sales_kes, 2) AS monthly_sales_kes,
       ROUND(SUM(monthly_sales_kes) OVER (ORDER BY month), 2) AS running_total_sales_kes
FROM (
    SELECT DATE_TRUNC('month', order_date) AS month,
           SUM(order_net_sales_kes) AS monthly_sales_kes
    FROM orders
    WHERE order_status <> 'Cancelled'
    GROUP BY DATE_TRUNC('month', order_date)
) AS monthly_sales
ORDER BY month;

-- Q15. Product Ranking Within Category
SELECT category, product_name, total_sales_kes,
       RANK() OVER (PARTITION BY category ORDER BY total_sales_kes DESC) AS rank_within_category
FROM (
    SELECT p.category, p.product_name,
           ROUND(SUM(oi.line_net_sales_kes), 2) AS total_sales_kes
    FROM order_items oi
    JOIN orders o ON oi.order_id = o.order_id
    JOIN products p ON oi.product_id = p.product_id
    WHERE o.order_status <> 'Cancelled'
    GROUP BY p.category, p.product_name
) AS product_sales
ORDER BY category, rank_within_category;

-- Q16. Customer Revenue Contribution Percentage
SELECT customer_name, total_sales_kes,
       ROUND(total_sales_kes / SUM(total_sales_kes) OVER () * 100, 2) AS revenue_contribution_pct
FROM (
    SELECT c.customer_name, SUM(o.order_net_sales_kes) AS total_sales_kes
    FROM orders o
    JOIN customers c ON o.customer_id = c.customer_id
    WHERE o.order_status <> 'Cancelled'
    GROUP BY c.customer_id, c.customer_name
) AS customer_sales
ORDER BY total_sales_kes DESC
LIMIT 20;

-- Q17. Pareto / Cumulative Customer Revenue
SELECT customer_name, total_sales_kes,
       ROUND(100.0 * total_sales_kes / SUM(total_sales_kes) OVER (), 2) AS revenue_pct,
       ROUND(100.0 * SUM(total_sales_kes) OVER (ORDER BY total_sales_kes DESC) /
             SUM(total_sales_kes) OVER (), 2) AS cumulative_revenue_pct
FROM (
    SELECT c.customer_name, SUM(o.order_net_sales_kes) AS total_sales_kes
    FROM orders o
    JOIN customers c ON o.customer_id = c.customer_id
    WHERE o.order_status <> 'Cancelled'
    GROUP BY c.customer_id, c.customer_name
) AS customer_sales
ORDER BY total_sales_kes DESC;

-- Q18. Customer Value Tiers
SELECT customer_name, total_sales_kes,
       CASE WHEN total_sales_kes >= 750000 THEN 'High Value'
            WHEN total_sales_kes >= 350000 THEN 'Medium Value'
            ELSE 'Low Value' END AS customer_value_tier
FROM (
    SELECT c.customer_name, SUM(o.order_net_sales_kes) AS total_sales_kes
    FROM orders o
    JOIN customers c ON o.customer_id = c.customer_id
    WHERE o.order_status <> 'Cancelled'
    GROUP BY c.customer_id, c.customer_name
) AS customer_sales
ORDER BY total_sales_kes DESC;

-- SECTION D: PROFITABILITY & OPERATIONS

-- Q19. Sales Channel Profitability
SELECT o.sales_channel,
       ROUND(SUM(oi.line_net_sales_kes), 2) AS total_sales_kes,
       ROUND(SUM(oi.line_net_sales_kes - (oi.quantity * p.unit_cost_kes)), 2) AS estimated_profit_kes,
       ROUND(100.0 * SUM(oi.line_net_sales_kes - (oi.quantity * p.unit_cost_kes)) /
             NULLIF(SUM(oi.line_net_sales_kes), 0), 2) AS estimated_profit_margin_pct
FROM order_items oi
JOIN orders o ON oi.order_id = o.order_id
JOIN products p ON oi.product_id = p.product_id
WHERE o.order_status <> 'Cancelled'
GROUP BY o.sales_channel
ORDER BY estimated_profit_kes DESC;

-- Q20. Order Status Impact
SELECT order_status, COUNT(*) AS total_orders,
       ROUND(SUM(order_net_sales_kes), 2) AS total_sales_kes,
       ROUND(AVG(order_net_sales_kes), 2) AS average_order_value_kes,
       ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (), 2) AS order_share_pct
FROM orders
GROUP BY order_status
ORDER BY total_orders DESC;

-- Q21. Return & Cancellation Rate by Channel
SELECT sales_channel, COUNT(*) AS total_orders,
       SUM(CASE WHEN order_status = 'Returned' THEN 1 ELSE 0 END) AS returned_orders,
       SUM(CASE WHEN order_status = 'Cancelled' THEN 1 ELSE 0 END) AS cancelled_orders,
       ROUND(100.0 * SUM(CASE WHEN order_status = 'Returned' THEN 1 ELSE 0 END) / COUNT(*), 2) AS return_rate_pct,
       ROUND(100.0 * SUM(CASE WHEN order_status = 'Cancelled' THEN 1 ELSE 0 END) / COUNT(*), 2) AS cancellation_rate_pct
FROM orders
GROUP BY sales_channel
ORDER BY cancellation_rate_pct DESC, return_rate_pct DESC;

-- Q22. Delivery Performance & Customer Satisfaction
SELECT sales_channel, COUNT(*) AS total_orders,
       ROUND(AVG(delivery_days), 2) AS avg_delivery_days,
       ROUND(AVG(customer_rating), 2) AS avg_customer_rating
FROM orders
WHERE order_status <> 'Cancelled'
GROUP BY sales_channel
ORDER BY avg_delivery_days ASC;

-- Q23. Payment Method Performance
SELECT payment_method, COUNT(*) AS total_payments,
       ROUND(SUM(amount_kes), 2) AS total_amount_kes,
       ROUND(AVG(amount_kes), 2) AS average_payment_kes
FROM payments
WHERE payment_status = 'Paid'
GROUP BY payment_method
ORDER BY total_amount_kes DESC;

-- Q24. Payment Failure / Non-Paid Analysis
SELECT payment_method, COUNT(*) AS total_transactions,
       SUM(CASE WHEN payment_status = 'Paid' THEN 1 ELSE 0 END) AS paid_transactions,
       SUM(CASE WHEN payment_status <> 'Paid' THEN 1 ELSE 0 END) AS non_paid_transactions,
       ROUND(100.0 * SUM(CASE WHEN payment_status <> 'Paid' THEN 1 ELSE 0 END) / COUNT(*), 2) AS non_paid_rate_pct
FROM payments
GROUP BY payment_method
ORDER BY non_paid_rate_pct DESC;

-- Q25. Store Performance
SELECT s.store_name, s.county, s.region,
       COUNT(o.order_id) AS total_orders,
       ROUND(SUM(o.order_net_sales_kes), 2) AS total_sales_kes,
       ROUND(AVG(o.order_net_sales_kes), 2) AS average_order_value_kes
FROM orders o
JOIN stores s ON o.store_id = s.store_id
WHERE o.order_status <> 'Cancelled'
GROUP BY s.store_id, s.store_name, s.county, s.region
ORDER BY total_sales_kes DESC;

-- Q26. Year-over-Year Growth
SELECT EXTRACT(YEAR FROM order_date)::INT AS sales_year,
       ROUND(SUM(order_net_sales_kes), 2) AS total_sales_kes,
       ROUND(100.0 * (SUM(order_net_sales_kes) -
             LAG(SUM(order_net_sales_kes)) OVER (ORDER BY EXTRACT(YEAR FROM order_date))) /
             NULLIF(LAG(SUM(order_net_sales_kes)) OVER (ORDER BY EXTRACT(YEAR FROM order_date)), 0), 2)
       AS yoy_growth_pct
FROM orders
WHERE order_status <> 'Cancelled'
GROUP BY EXTRACT(YEAR FROM order_date)
ORDER BY sales_year;

-- Q27. Top 3 Products per Category
SELECT category, product_name, total_sales_kes, product_rank
FROM (
    SELECT p.category, p.product_name,
           ROUND(SUM(oi.line_net_sales_kes), 2) AS total_sales_kes,
           RANK() OVER (PARTITION BY p.category ORDER BY SUM(oi.line_net_sales_kes) DESC) AS product_rank
    FROM order_items oi
    JOIN orders o ON oi.order_id = o.order_id
    JOIN products p ON oi.product_id = p.product_id
    WHERE o.order_status <> 'Cancelled'
    GROUP BY p.category, p.product_name
) AS ranked_products
WHERE product_rank <= 3
ORDER BY category, product_rank;

-- Q28. Profitability by Product
SELECT p.category, p.product_name,
       ROUND(SUM(oi.line_net_sales_kes), 2) AS total_sales_kes,
       ROUND(SUM(oi.quantity * p.unit_cost_kes), 2) AS estimated_cost_kes,
       ROUND(SUM(oi.line_net_sales_kes - (oi.quantity * p.unit_cost_kes)), 2) AS estimated_profit_kes,
       ROUND(100.0 * SUM(oi.line_net_sales_kes - (oi.quantity * p.unit_cost_kes)) /
             NULLIF(SUM(oi.line_net_sales_kes), 0), 2) AS estimated_profit_margin_pct
FROM order_items oi
JOIN orders o ON oi.order_id = o.order_id
JOIN products p ON oi.product_id = p.product_id
WHERE o.order_status <> 'Cancelled'
GROUP BY p.category, p.product_name
ORDER BY estimated_profit_kes DESC;

-- Q29. Profitability by Category
SELECT p.category,
       ROUND(SUM(oi.line_net_sales_kes), 2) AS total_sales_kes,
       ROUND(SUM(oi.quantity * p.unit_cost_kes), 2) AS estimated_cost_kes,
       ROUND(SUM(oi.line_net_sales_kes - (oi.quantity * p.unit_cost_kes)), 2) AS estimated_profit_kes,
       ROUND(100.0 * SUM(oi.line_net_sales_kes - (oi.quantity * p.unit_cost_kes)) /
             NULLIF(SUM(oi.line_net_sales_kes), 0), 2) AS estimated_profit_margin_pct
FROM order_items oi
JOIN orders o ON oi.order_id = o.order_id
JOIN products p ON oi.product_id = p.product_id
WHERE o.order_status <> 'Cancelled'
GROUP BY p.category
ORDER BY estimated_profit_kes DESC;

-- SECTION E: RFM CUSTOMER ANALYTICS

-- Q30. RFM Base Analysis
SELECT c.customer_name,
       CURRENT_DATE - MAX(o.order_date::date) AS recency_days,
       COUNT(o.order_id) AS frequency,
       ROUND(SUM(o.order_net_sales_kes), 2) AS monetary_value_kes
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
WHERE o.order_status <> 'Cancelled'
GROUP BY c.customer_id, c.customer_name
ORDER BY monetary_value_kes DESC;

-- Q31. RFM Customer Segmentation
SELECT customer_name, recency_days, frequency, monetary_value_kes,
       r_score, f_score, m_score,
       CASE WHEN r_score >= 4 AND f_score >= 4 AND m_score >= 4 THEN 'Champions'
            WHEN f_score >= 4 AND m_score >= 3 THEN 'Loyal Customers'
            WHEN r_score >= 4 AND f_score >= 2 THEN 'Potential Loyalists'
            WHEN r_score <= 2 AND (f_score >= 3 OR m_score >= 3) THEN 'At Risk'
            WHEN r_score <= 2 AND f_score <= 2 AND m_score <= 2 THEN 'Lost Customers'
            ELSE 'Needs Attention' END AS rfm_segment
FROM (
    SELECT customer_name, recency_days, frequency, monetary_value_kes,
           6 - NTILE(5) OVER (ORDER BY recency_days ASC) AS r_score,
           NTILE(5) OVER (ORDER BY frequency ASC) AS f_score,
           NTILE(5) OVER (ORDER BY monetary_value_kes ASC) AS m_score
    FROM (
        SELECT c.customer_name,
               CURRENT_DATE - MAX(o.order_date::date) AS recency_days,
               COUNT(o.order_id) AS frequency,
               ROUND(SUM(o.order_net_sales_kes), 2) AS monetary_value_kes
        FROM orders o
        JOIN customers c ON o.customer_id = c.customer_id
        WHERE o.order_status <> 'Cancelled'
        GROUP BY c.customer_id, c.customer_name
    ) AS rfm_base
) AS rfm_scores
ORDER BY r_score DESC, f_score DESC, m_score DESC, monetary_value_kes DESC;

-- Q32. RFM Segment Summary
SELECT rfm_segment,
       COUNT(*) AS customer_count,
       ROUND(SUM(monetary_value_kes), 2) AS segment_revenue_kes,
       ROUND(AVG(monetary_value_kes), 2) AS avg_customer_value_kes
FROM (
    SELECT customer_name, recency_days, frequency, monetary_value_kes,
           r_score, f_score, m_score,
           CASE WHEN r_score >= 4 AND f_score >= 4 AND m_score >= 4 THEN 'Champions'
                WHEN f_score >= 4 AND m_score >= 3 THEN 'Loyal Customers'
                WHEN r_score >= 4 AND f_score >= 2 THEN 'Potential Loyalists'
                WHEN r_score <= 2 AND (f_score >= 3 OR m_score >= 3) THEN 'At Risk'
                WHEN r_score <= 2 AND f_score <= 2 AND m_score <= 2 THEN 'Lost Customers'
                ELSE 'Needs Attention' END AS rfm_segment
    FROM (
        SELECT customer_name, recency_days, frequency, monetary_value_kes,
               6 - NTILE(5) OVER (ORDER BY recency_days ASC) AS r_score,
               NTILE(5) OVER (ORDER BY frequency ASC) AS f_score,
               NTILE(5) OVER (ORDER BY monetary_value_kes ASC) AS m_score
        FROM (
            SELECT c.customer_name,
                   CURRENT_DATE - MAX(o.order_date::date) AS recency_days,
                   COUNT(o.order_id) AS frequency,
                   ROUND(SUM(o.order_net_sales_kes), 2) AS monetary_value_kes
            FROM orders o
            JOIN customers c ON o.customer_id = c.customer_id
            WHERE o.order_status <> 'Cancelled'
            GROUP BY c.customer_id, c.customer_name
        ) AS rfm_base
    ) AS rfm_scores
) AS segmented_customers
GROUP BY rfm_segment
ORDER BY segment_revenue_kes DESC;
