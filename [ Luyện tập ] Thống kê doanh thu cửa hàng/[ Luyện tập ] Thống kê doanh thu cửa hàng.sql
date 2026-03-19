CREATE TABLE orders (
	id SERIAL PRIMARY KEY,
	customer_id INT,
	order_date DATE,
	total_amount NUMERIC(10, 2)
);
INSERT INTO orders (customer_id, order_date, total_amount) VALUES
(1, '2022-01-15', 5000000),
(2, '2022-03-20', 12000000),
(3, '2022-07-10', 8000000),

(1, '2023-02-05', 15000000),
(2, '2023-06-18', 20000000),
(3, '2023-11-25', 18000000),

(1, '2024-01-12', 25000000),
(2, '2024-04-30', 10000000),
(3, '2024-08-09', 30000000),
(4, '2024-10-21', 12000000),
(5, '2024-12-05', 9000000);
-- 1. Hiển thị tổng doanh thu, số đơn hàng, giá trị trung bình mỗi đơn (dùng SUM, COUNT, AVG) - Đặt bí danh cột lần lượt là total_revenue, total_orders, average_order_value
SELECT 
    SUM(total_amount) AS total_revenue,
    COUNT(*) AS total_orders,
    AVG(total_amount) AS average_order_value
FROM orders;
-- 2.Nhóm dữ liệu theo năm đặt hàng, hiển thị doanh thu từng năm (GROUP BY EXTRACT(YEAR FROM order_date))
SELECT 
    EXTRACT(YEAR FROM order_date) AS year,
    SUM(total_amount) AS total_revenue
FROM orders
GROUP BY EXTRACT(YEAR FROM order_date)
ORDER BY year;
-- 3. Chỉ hiển thị các năm có doanh thu trên 50 triệu (HAVING)
SELECT 
    EXTRACT(YEAR FROM order_date) AS year,
    SUM(total_amount) AS total_revenue
FROM orders
GROUP BY EXTRACT(YEAR FROM order_date)
HAVING SUM(total_amount) > 50000000
ORDER BY year;
-- 4. Hiển thị 5 đơn hàng có giá trị cao nhất (dùng ORDER BY + LIMIT)
SELECT *
FROM orders
ORDER BY total_amount DESC
LIMIT 5;