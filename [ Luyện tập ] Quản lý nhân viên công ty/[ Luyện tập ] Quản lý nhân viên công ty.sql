CREATE TABLE employee (
	id SERIAL PRIMARY KEY, 
	full_name VARCHAR(100),
	department VARCHAR(50),
	salary NUMERIC(10, 2),
	hire_date DATE
);
-- 1.Thêm 6 nhân viên mới
INSERT INTO employee (full_name, department, salary, hire_date) VALUES
('Nguyen Van An', 'IT', 12000000, '2023-03-15'),
('Tran Thi Binh', 'HR', 8000000, '2022-07-20'),
('Le Van Cuong', 'IT', 15000000, '2023-01-10'),
('Pham Thi An', 'Marketing', 7000000, '2023-11-05'),
('Hoang Van Dung', 'Sales', 5500000, '2024-02-01'),
('Vo Thi Lan', 'IT', 9000000, '2023-06-25');
-- 2. Cập nhật mức lương tăng 10% cho nhân viên thuộc phòng IT
UPDATE employee
SET salary = salary * 1.10
WHERE department = 'IT';
-- 3. Xóa nhân viên có mức lương dưới 6,000,000
DELETE FROM employee
WHERE salary < 6000000;
-- 4. Liệt kê các nhân viên có tên chứa chữ “An” (không phân biệt hoa thường)
SELECT *
FROM employee
WHERE full_name ILIKE '%An%';
-- 5. Hiển thị các nhân viên có ngày vào làm việc trong khoảng từ '2023-01-01' đến '2023-12-31'
SELECT *
FROM employee
WHERE hire_date BETWEEN '2023-01-01' AND '2023-12-31';