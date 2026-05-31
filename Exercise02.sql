--Viết truy vấn con (Subquery) để tìm sản phẩm có doanh thu cao nhất trong bảng orders
SELECT
    p.product_name,
    SUM(o.total_price) AS total_revenue
FROM products p
         JOIN orders o ON p.product_id = o.product_id
GROUP BY p.product_id, p.product_name
HAVING SUM(o.total_price) = (
    -- Subquery: Tìm mức doanh thu cao nhất trong số các sản phẩm
    SELECT MAX(revenue)
    FROM (
             SELECT SUM(total_price) AS revenue
             FROM orders
             GROUP BY product_id
         ) AS max_revenue_subquery
);

--Truy vấn tổng doanh thu theo từng nhóm Category (JOIN + GROUP BY)
SELECT
    p.category,
    SUM(o.total_price) AS total_revenue
FROM products p
         JOIN orders o ON p.product_id = o.product_id
GROUP BY p.category
ORDER BY total_revenue DESC;