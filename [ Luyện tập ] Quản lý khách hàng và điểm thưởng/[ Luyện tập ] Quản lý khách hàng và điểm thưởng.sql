CREATE TABLE customers (
	id SERIAL PRIMARY KEY,
	name VARCHAR(100),
	email VARCHAR(100),
	phone VARCHAR(20),
	points INT
);
-- 1.Thêm 7 khách hàng (trong đó có 1 người không có email)
INSERT INTO customers (name, email, phone, points) VALUES
('Nguyen Van An', 'an@gmail.com', '0901234567', 100),
('Tran Thi Binh', 'binh@gmail.com', '0902345678', 200),
('Le Van Cuong', 'cuong@gmail.com', '0903456789', 150),
('Pham Thi Dung', NULL, '0904567890', 80), -- không có email
('Hoang Van Em', 'em@gmail.com', '0905678901', 300),
('Vo Thi Giang', 'giang@gmail.com', '0906789012', 120),
('Do Van Hung', 'hung@gmail.com', '0907890123', 250);
-- 2. Truy vấn danh sách tên khách hàng duy nhất (DISTINCT)
SELECT DISTINCT name
FROM customers;
-- 3. Tìm các khách hàng chưa có email (IS NULL)
SELECT *
FROM customers
WHERE email IS NULL;
-- 4. Hiển thị 3 khách hàng có điểm thưởng cao nhất, bỏ qua khách hàng cao điểm nhất (gợi ý: dùng OFFSET)
SELECT *
FROM customers
ORDER BY points DESC
OFFSET 1
LIMIT 3;
-- 5. Sắp xếp danh sách khách hàng theo tên giảm dần
SELECT *
FROM customers
ORDER BY name DESC;