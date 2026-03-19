CREATE TABLE department (
	id SERIAL PRIMARY KEY,
	name VARCHAR(50)
);

CREATE TABLE employee (
	id SERIAL PRIMARY KEY,
	full_name VARCHAR(100),
	department_id INT,
	salary NUMERIC(10,2)
);
-- insert bảng phòng ban
INSERT INTO department (name) VALUES
('IT'),
('HR'),
('Marketing'),
('Sales'),
('Finance');
-- insert bảng nhân viên
INSERT INTO employee (full_name, department_id, salary) VALUES
('Nguyen Van An', 1, 15000000),
('Tran Thi Binh', 2, 9000000),
('Le Van Cuong', 1, 20000000),
('Pham Thi Dung', 3, 12000000),
('Hoang Van Em', 4, 8000000),
('Vo Thi Giang', 5, 17000000),
('Do Van Hung', 1, 22000000),
('Bui Thi Lan', 2, 9500000);

-- 1. Liệt kê danh sách nhân viên cùng tên phòng ban của họ (INNER JOIN)
SELECT e.full_name, d.name
FROM employee e JOIN department d ON e.department_id = d.id
-- 2. Tính lương trung bình của từng phòng ban, hiển thị:
-- 	a. department_name
-- 	b. avg_salary
-- 	c. Gợi ý: dùng GROUP BY và bí danh cột
SELECT d.name AS department_name, AVG(e.salary) AS avg_salary
FROM employee e
JOIN department d ON e.department_id = d.id
GROUP BY d.name;
-- 3. Hiển thị các phòng ban có lương trung bình > 10 triệu (HAVING)
SELECT d.name AS department_name, AVG(e.salary) AS avg_salary
FROM employee e
JOIN department d ON e.department_id = d.id
GROUP BY d.name
HAVING AVG(e.salary) > 10000000;
-- 4. Liệt kê phòng ban không có nhân viên nào (LEFT JOIN + WHERE employee.id IS NULL)
SELECT d.name
FROM department d
LEFT JOIN employee e ON e.department_id = d.id
WHERE e.id IS NULL;