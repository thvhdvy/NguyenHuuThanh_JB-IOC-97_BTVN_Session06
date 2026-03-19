CREATE TABLE products (
	id SERIAL PRIMARY KEY,
	name VARCHAR(100),
	category VARCHAR(50),
	price NUMERIC(10, 2),
	stock INT
)

-- 1. Thêm 5 sản phẩm vào bảng bằng lệnh INSERT
INSERT INTO products (name, category, price, stock) VALUES
('Laptop Dell XPS 13', 'Điện tử', 25000000, 10),
('iPhone 14', 'Điện tử', 22000000, 15),
('Tai nghe Sony', 'Điện tử', 3000000, 50),
('Bàn phím cơ', 'Phụ kiện', 1500000, 30),
('Chuột Logitech', 'Phụ kiện', 800000, 40);
-- 2. Hiển thị danh sách toàn bộ sản phẩm
SELECT * FROM products;
-- 3. Hiển thị 3 sản phẩm có giá cao nhất
SELECT * 
FROM products
ORDER BY price DESC
LIMIT 3;
-- 4. Hiển thị các sản phẩm thuộc danh mục “Điện tử” có giá nhỏ hơn 10,000,000
SELECT *
FROM products
WHERE category = 'Điện tử'
  AND price < 10000000;
-- 5. Sắp xếp sản phẩm theo số lượng tồn kho tăng dần
SELECT *
FROM products
ORDER BY stock ASC;