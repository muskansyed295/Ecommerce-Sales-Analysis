SELECT table_name
FROM information_schema.tables
WHERE table_schema = 'public'
ORDER BY table_name;

CREATE TABLE products (
    product_id VARCHAR(10) PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50),
    unit_cost NUMERIC(12,2),
    list_price NUMERIC(12,2)
);

CREATE TABLE orders (
    order_id VARCHAR(12) PRIMARY KEY,
    customer_id VARCHAR(10),
    order_date DATE,
    region VARCHAR(30),
    order_status VARCHAR(30),
    payment_method VARCHAR(30),
    FOREIGN KEY (customer_id)
        REFERENCES customers(customer_id)
);

CREATE TABLE order_items (
    order_id VARCHAR(12),
    product_id VARCHAR(10),
    quantity INTEGER,
    unit_price NUMERIC(12,2),
    discount_pct NUMERIC(5,2),
    sales_amount NUMERIC(12,2),
    cost_amount NUMERIC(12,2),
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

SELECT table_name
FROM information_schema.tables
WHERE table_schema = 'public'
ORDER BY table_name;

SELECT 'customers' AS table_name, COUNT(*) FROM customers
UNION ALL
SELECT 'products', COUNT(*) FROM products
UNION ALL
SELECT 'orders', COUNT(*) FROM orders
UNION ALL
SELECT 'order_items', COUNT(*) FROM order_items;

SELECT
    COUNT(*) AS total_rows,
    COUNT(*) FILTER (WHERE customer_id IS NULL) AS missing_customer_ids,
    COUNT(*) FILTER (WHERE customer_name IS NULL) AS missing_names,
    COUNT(*) FILTER (WHERE region IS NULL) AS missing_regions
FROM customers;

SELECT customer_id, COUNT(*)
FROM customers
GROUP BY customer_id
HAVING COUNT(*) > 1;

SELECT *
FROM products
WHERE unit_cost <= 0
   OR list_price <= 0;

   SELECT
    order_status,
    COUNT(*) AS total_orders
FROM orders
GROUP BY order_status
ORDER BY total_orders DESC;

SELECT
    ROUND(SUM(sales_amount), 2) AS total_revenue
FROM order_items;


SELECT
    p.product_name,
    p.category,
    ROUND(SUM(oi.sales_amount), 2) AS revenue
FROM order_items oi
JOIN products p
    ON oi.product_id = p.product_id
GROUP BY p.product_name, p.category
ORDER BY revenue DESC
LIMIT 10;

SELECT
    o.region,
    ROUND(SUM(oi.sales_amount), 2) AS revenue
FROM orders o
JOIN order_items oi
    ON o.order_id = oi.order_id
GROUP BY o.region
ORDER BY revenue DESC;

SELECT
    DATE_TRUNC('month', o.order_date)::DATE AS month,
    ROUND(SUM(oi.sales_amount), 2) AS revenue
FROM orders o
JOIN order_items oi
    ON o.order_id = oi.order_id
GROUP BY month
ORDER BY month;

SELECT
    ROUND(SUM(oi.sales_amount), 2) AS delivered_revenue,
    ROUND(SUM(oi.cost_amount), 2) AS delivered_cost,
    ROUND(SUM(oi.sales_amount - oi.cost_amount), 2) AS delivered_profit
FROM orders o
JOIN order_items oi
    ON o.order_id = oi.order_id
WHERE o.order_status = 'Delivered';

SELECT
    ROUND(SUM(oi.sales_amount), 2) AS revenue,
    ROUND(SUM(oi.sales_amount - oi.cost_amount), 2) AS profit,
    ROUND(
        SUM(oi.sales_amount - oi.cost_amount)
        / NULLIF(SUM(oi.sales_amount), 0) * 100,
        2
    ) AS profit_margin_pct
FROM orders o
JOIN order_items oi
    ON o.order_id = oi.order_id
WHERE o.order_status = 'Delivered';

SELECT
    DATE_TRUNC('month', o.order_date)::DATE AS month,
    ROUND(SUM(oi.sales_amount), 2) AS monthly_revenue
FROM orders o
JOIN order_items oi
    ON o.order_id = oi.order_id
WHERE o.order_status = 'Delivered'
GROUP BY month
ORDER BY month;

SELECT
    p.product_name,
    p.category,
    ROUND(SUM(oi.sales_amount), 2) AS revenue,
    ROUND(SUM(oi.sales_amount - oi.cost_amount), 2) AS profit
FROM order_items oi
JOIN orders o ON oi.order_id = o.order_id
JOIN products p ON oi.product_id = p.product_id
WHERE o.order_status = 'Delivered'
GROUP BY p.product_name, p.category
ORDER BY revenue DESC
LIMIT 10;

SELECT
    o.region,
    ROUND(SUM(oi.sales_amount), 2) AS revenue,
    ROUND(SUM(oi.sales_amount - oi.cost_amount), 2) AS profit,
    ROUND(
        SUM(oi.sales_amount - oi.cost_amount)
        / NULLIF(SUM(oi.sales_amount), 0) * 100,
        2
    ) AS profit_margin_pct
FROM orders o
JOIN order_items oi
    ON o.order_id = oi.order_id
WHERE o.order_status = 'Delivered'
GROUP BY o.region
ORDER BY revenue DESC;

SELECT
    p.category,
    ROUND(SUM(oi.sales_amount), 2) AS revenue,
    ROUND(SUM(oi.cost_amount), 2) AS cost,
    ROUND(SUM(oi.sales_amount - oi.cost_amount), 2) AS profit,
    ROUND(
        SUM(oi.sales_amount - oi.cost_amount)
        / NULLIF(SUM(oi.sales_amount), 0) * 100,
        2
    ) AS profit_margin_pct
FROM order_items oi
JOIN orders o ON oi.order_id = o.order_id
JOIN products p ON oi.product_id = p.product_id
WHERE o.order_status = 'Delivered'
GROUP BY p.category
ORDER BY revenue DESC;

SELECT
    c.customer_id,
    c.customer_name,
    c.region,
    COUNT(DISTINCT o.order_id) AS total_orders,
    ROUND(SUM(oi.sales_amount), 2) AS total_spent
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
WHERE o.order_status = 'Delivered'
GROUP BY c.customer_id, c.customer_name, c.region
ORDER BY total_spent DESC
LIMIT 10;

WITH customer_orders AS (
    SELECT
        customer_id,
        COUNT(DISTINCT order_id) AS order_count
    FROM orders
    WHERE order_status = 'Delivered'
    GROUP BY customer_id
)
SELECT
    CASE
        WHEN order_count = 1 THEN 'One-time Customer'
        ELSE 'Repeat Customer'
    END AS customer_type,
    COUNT(*) AS total_customers
FROM customer_orders
GROUP BY customer_type;

SELECT
    ROUND(
        SUM(oi.sales_amount) /
        COUNT(DISTINCT o.order_id),
        2
    ) AS average_order_value
FROM orders o
JOIN order_items oi
    ON o.order_id = oi.order_id
WHERE o.order_status = 'Delivered';

SELECT
    c.customer_id,
    c.customer_name,
    MAX(o.order_date) AS last_order_date,
    CURRENT_DATE - MAX(o.order_date) AS recency_days,
    COUNT(DISTINCT o.order_id) AS frequency,
    ROUND(SUM(oi.sales_amount), 2) AS monetary_value
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
WHERE o.order_status = 'Delivered'
GROUP BY c.customer_id, c.customer_name
ORDER BY monetary_value DESC;

WITH rfm AS (
    SELECT
        c.customer_id,
        MAX(o.order_date) AS last_order_date,
        COUNT(DISTINCT o.order_id) AS frequency,
        SUM(oi.sales_amount) AS monetary
    FROM customers c
    JOIN orders o ON c.customer_id = o.customer_id
    JOIN order_items oi ON o.order_id = oi.order_id
    WHERE o.order_status = 'Delivered'
    GROUP BY c.customer_id
),
scores AS (
    SELECT *,
        NTILE(5) OVER (ORDER BY last_order_date ASC) AS r_score,
        NTILE(5) OVER (ORDER BY frequency ASC) AS f_score,
        NTILE(5) OVER (ORDER BY monetary ASC) AS m_score
    FROM rfm
)
SELECT
    customer_id,
    r_score,
    f_score,
    m_score,
    r_score + f_score + m_score AS rfm_score
FROM scores
ORDER BY rfm_score DESC;

WITH rfm AS (
    SELECT
        c.customer_id,
        MAX(o.order_date) AS last_order_date,
        COUNT(DISTINCT o.order_id) AS frequency,
        SUM(oi.sales_amount) AS monetary
    FROM customers c
    JOIN orders o ON c.customer_id = o.customer_id
    JOIN order_items oi ON o.order_id = oi.order_id
    WHERE o.order_status = 'Delivered'
    GROUP BY c.customer_id
),
scores AS (
    SELECT *,
        NTILE(5) OVER (ORDER BY last_order_date ASC) AS r_score,
        NTILE(5) OVER (ORDER BY frequency ASC) AS f_score,
        NTILE(5) OVER (ORDER BY monetary ASC) AS m_score
    FROM rfm
)
SELECT
    CASE
        WHEN r_score >= 4 AND f_score >= 4 AND m_score >= 4
            THEN 'Champions'
        WHEN f_score >= 4 AND r_score >= 3
            THEN 'Loyal Customers'
        WHEN r_score >= 4 AND f_score <= 2
            THEN 'Potential Loyalists'
        WHEN r_score <= 2
            THEN 'At Risk'
        ELSE 'Others'
    END AS customer_segment,
    COUNT(*) AS total_customers
FROM scores
GROUP BY customer_segment
ORDER BY total_customers DESC;

SELECT
    CASE
        WHEN oi.discount_pct = 0 THEN 'No Discount'
        WHEN oi.discount_pct <= 0.05 THEN '1-5%'
        WHEN oi.discount_pct <= 0.10 THEN '6-10%'
        WHEN oi.discount_pct <= 0.15 THEN '11-15%'
        ELSE '16-20%'
    END AS discount_range,
    COUNT(*) AS total_items,
    ROUND(SUM(oi.sales_amount), 2) AS revenue,
    ROUND(SUM(oi.sales_amount - oi.cost_amount), 2) AS profit,
    ROUND(
        SUM(oi.sales_amount - oi.cost_amount)
        / NULLIF(SUM(oi.sales_amount), 0) * 100,
        2
    ) AS profit_margin_pct
FROM order_items oi
JOIN orders o ON oi.order_id = o.order_id
WHERE o.order_status = 'Delivered'
GROUP BY discount_range
ORDER BY MIN(oi.discount_pct);

SELECT
    order_status,
    COUNT(*) AS total_orders,
    ROUND(
        COUNT(*) * 100.0 /
        SUM(COUNT(*)) OVER (),
        2
    ) AS percentage
FROM orders
GROUP BY order_status
ORDER BY total_orders DESC;

WITH monthly_sales AS (
    SELECT
        DATE_TRUNC('month', o.order_date)::DATE AS month,
        SUM(oi.sales_amount) AS revenue
    FROM orders o
    JOIN order_items oi ON o.order_id = oi.order_id
    WHERE o.order_status = 'Delivered'
    GROUP BY month
),
growth AS (
    SELECT
        month,
        revenue,
        LAG(revenue) OVER (ORDER BY month) AS previous_month_revenue
    FROM monthly_sales
)
SELECT
    month,
    ROUND(revenue, 2) AS revenue,
    ROUND(previous_month_revenue, 2) AS previous_month_revenue,
    ROUND(
        (revenue - previous_month_revenue)
        / NULLIF(previous_month_revenue, 0) * 100,
        2
    ) AS mom_growth_pct
FROM growth
ORDER BY month;