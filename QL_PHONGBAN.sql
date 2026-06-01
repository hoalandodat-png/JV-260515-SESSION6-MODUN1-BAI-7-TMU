-- 1. Tạo Schema TMU_DPD
CREATE SCHEMA TMU_DPD;

-- 2. Tạo bảng Department
CREATE TABLE TMU_DPD.Department (
                                    id SERIAL PRIMARY KEY,
                                    name VARCHAR(50)
);

-- 3. Tạo bảng Employee
CREATE TABLE TMU_DPD.Employee (
                                  id SERIAL PRIMARY KEY,
                                  full_name VARCHAR(100),
                                  department_id INT,
                                  salary NUMERIC(10,2)
);
-- Thêm dữ liệu mẫu vào bảng Department
INSERT INTO TMU_DPD.Department (name)
VALUES
    ('IT'),
    ('HR'),
    ('Marketing'),
    ('Sales'); -- Phòng Sales cố tình không có nhân viên để test yêu cầu 4

-- Thêm dữ liệu mẫu vào bảng Employee
INSERT INTO TMU_DPD.Employee (full_name, department_id, salary)
VALUES
    ('Nguyễn Văn A', 1, 15000000.00), -- Thuộc IT
    ('Trần Thị B', 1, 12000000.00), -- Thuộc IT
    ('Lê Hoàng C', 2, 8000000.00),  -- Thuộc HR
    ('Phạm Thanh D', 3, 11000000.00); -- Thuộc Marketing

-- Yêu cầu 1: Liệt kê danh sách nhân viên cùng tên phòng ban (INNER JOIN)
SELECT
    e.full_name AS "Tên nhân viên",
    d.name AS "Tên phòng ban"
FROM TMU_DPD.Employee e
         INNER JOIN TMU_DPD.Department d ON e.department_id = d.id;

-- Yêu cầu 2: Tính lương trung bình của từng phòng ban
SELECT
    d.name AS department_name,
    AVG(e.salary) AS avg_salary
FROM TMU_DPD.Department d
         INNER JOIN TMU_DPD.Employee e ON d.id = e.department_id
GROUP BY d.name;

-- Yêu cầu 3: Hiển thị các phòng ban có lương trung bình > 10 triệu
SELECT
    d.name AS department_name,
    AVG(e.salary) AS avg_salary
FROM TMU_DPD.Department d
         INNER JOIN TMU_DPD.Employee e ON d.id = e.department_id
GROUP BY d.name
HAVING AVG(e.salary) > 10000000;

-- Yêu cầu 4: Liệt kê phòng ban không có nhân viên nào (LEFT JOIN + IS NULL)
SELECT
    d.name AS "Phòng ban trống"
FROM TMU_DPD.Department d
         LEFT JOIN TMU_DPD.Employee e ON d.id = e.department_id
WHERE e.id IS NULL;