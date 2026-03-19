CREATE TABLE course (
	id SERIAL PRIMARY KEY,
	title VARCHAR(100),
	instructor VARCHAR(50),
	price NUMERIC(10, 2),
	duration INT --số giờ học
);
-- 1. Thêm ít nhất 6 khóa học vào bảng
INSERT INTO course (title, instructor, price, duration) VALUES
('SQL Cơ bản', 'Nguyen Van A', 500000, 20),
('SQL Nâng cao', 'Tran Thi B', 1200000, 35),
('Python for Data Science', 'Le Van C', 1500000, 40),
('Java Backend', 'Pham Van D', 2000000, 45),
('Demo Machine Learning', 'Hoang Van E', 300000, 10),
('Web Development', 'Vo Thi F', 800000, 25);
-- 2. Cập nhật giá tăng 15% cho các khóa học có thời lượng trên 30 giờ
UPDATE course
SET price = price * 1.15
WHERE duration > 30;
-- 3. Xóa khóa học có tên chứa từ khóa “Demo”
DELETE FROM course
WHERE title ILIKE '%Demo%';
-- 4. Hiển thị các khóa học có tên chứa từ “SQL” (không phân biệt hoa thường)
SELECT *
FROM course
WHERE title ILIKE '%SQL%';
-- 5. Lấy 3 khóa học có giá nằm giữa 500,000 và 2,000,000, sắp xếp theo giá giảm dần
SELECT *
FROM course
WHERE price BETWEEN 500000 AND 2000000
ORDER BY price DESC
LIMIT 3;