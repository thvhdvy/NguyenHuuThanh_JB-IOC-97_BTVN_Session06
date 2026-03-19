CREATE TABLE old_customers (
	id SERIAL PRIMARY KEY,
	name VARCHAR(100),
	city VARCHAR(50)
);

CREATE TABLE new_customers (
	id SERIAL PRIMARY KEY,
	name VARCHAR(100),
	city VARCHAR(50)
);

INSERT INTO old_customers (name, city) VALUES
('Nguyen Van An', 'Hà Nội'),
('Tran Thi Binh', 'TP.HCM'),
('Le Van Cuong', 'Đà Nẵng'),
('Pham Thi Dung', 'Hà Nội'),
('Hoang Van Em', 'Cần Thơ'),
('Vo Thi Giang', 'Hải Phòng');

INSERT INTO new_customers (name, city) VALUES
('Nguyen Van An', 'Hà Nội'),      
('Tran Thi Binh', 'TP.HCM'),      
('Do Van Hung', 'Đà Nẵng'),
('Bui Thi Lan', 'Hà Nội'),
('Nguyen Van Khoa', 'Cần Thơ'),
('Le Thi Mai', 'Huế');

-- 1. Lấy danh sách tất cả khách hàng (cũ + mới) không trùng lặp (UNION)
SELECT * FROM old_customers
UNION
SELECT * FROM new_customers
-- 2. Tìm khách hàng vừa thuộc bảng OldCustomers vừa thuộc bảng NewCustomers (INTERSECT)
SELECT * FROM old_customers
INTERSECT
SELECT * FROM new_customers
-- 3. Tính số lượng khách hàng ở từng thành phố (dùng GROUP BY city)
SELECT city, COUNT(*) AS total_customers
		FROM (
		    SELECT city FROM old_customers
		    UNION ALL
		    SELECT city FROM new_customers
		)
GROUP BY city
-- 4. Tìm thành phố có nhiều khách hàng nhất (dùng Subquery và MAX)
SELECT city, COUNT(*) AS total_customers
FROM (
    SELECT city FROM old_customers
    UNION ALL
    SELECT city FROM new_customers
)
GROUP BY city
HAVING COUNT(*) = (
	SELECT MAX(total_temp)
	FROM (
		SELECT city, COUNT(*) AS total_temp
		FROM (
		    SELECT city FROM old_customers
		    UNION ALL
		    SELECT city FROM new_customers
		)
		GROUP BY city
	)
)
