CREATE TABLE products (
	id SERIAL PRIMARY KEY,
	name VARCHAR(100),
	category VARCHAR(50),
	price NUMERIC(10, 2)
);
CREATE TABLE order_detail (
	id SERIAL PRIMARY KEY,
	order_id INT,
	product_id INT REFERENCES products(id),
	quantity INT
);
-- insert dữ liệu mẫu
INSERT INTO products (name, category, price) VALUES
('Laptop Dell', 'Điện tử', 20000000),
('iPhone 14', 'Điện tử', 22000000),
('Tai nghe Sony', 'Điện tử', 3000000),
('Bàn phím cơ', 'Phụ kiện', 1500000),
('Chuột Logitech', 'Phụ kiện', 800000),
('Màn hình LG', 'Điện tử', 7000000),
('Ghế gaming', 'Nội thất', 5000000);
INSERT INTO order_detail (order_id, product_id, quantity) VALUES
(1, 1, 2),
(1, 3, 5),
(2, 2, 1),
(2, 4, 3),
(3, 1, 1),
(3, 5, 4),
(4, 6, 2),
(4, 3, 3),
(5, 2, 2),
(5, 7, 1);

-- 1. Tính tổng doanh thu từng sản phẩm, hiển thị product_name, total_sales (SUM(price * quantity))
SELECT p.id, p."name", SUM(p.price*od.quantity) as doanh_thu
FROM products p JOIN order_detail od ON p.id = od.product_id
GROUP BY p.id, p."name"
-- 2. Tính doanh thu trung bình theo từng loại sản phẩm (GROUP BY category)
SELECT p.category, AVG(p.price*od.quantity) as trung_binh
FROM products p JOIN order_detail od ON p.id = od.product_id
GROUP BY p.category
-- 3. Chỉ hiển thị các loại sản phẩm có doanh thu trung bình > 20 triệu (HAVING)
SELECT p.category, AVG(p.price*od.quantity) as trung_binh
FROM products p JOIN order_detail od ON p.id = od.product_id
GROUP BY p.category
HAVING AVG(p.price*od.quantity) > 20000000
-- 4. Hiển thị tên sản phẩm có doanh thu cao hơn doanh thu trung bình toàn bộ sản phẩm (dùng Subquery)
SELECT p.id, p."name", SUM(p.price*od.quantity) as doanh_thu
FROM products p JOIN order_detail od ON p.id = od.product_id
WHERE p.price > (
	SELECT AVG(p.price*od.quantity) as trung_binh
	FROM products p JOIN order_detail od ON p.id = od.product_id
)
GROUP BY p.id, p."name"
-- 5. Liệt kê toàn bộ sản phẩm và số lượng bán được (nếu có) – kể cả sản phẩm chưa có đơn hàng (LEFT JOIN)
SELECT p.id, p."name", COUNT(*) as so_luong_da_ban
FROM products p LEFT JOIN order_detail od ON p.id = od.product_id
GROUP BY p.id, p."name"