CREATE TABLE Department (
    department_id VARCHAR(10) PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL UNIQUE,
    location VARCHAR(255) NOT NULL
);

CREATE TABLE Employee (
    employee_id VARCHAR(10) PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone_number VARCHAR(15) NOT NULL UNIQUE,
    hire_date DATE NOT NULL,
    department_id VARCHAR(10) NOT NULL,
    FOREIGN KEY (department_id) REFERENCES Department(department_id)
);

CREATE TABLE Project (
    project_id INT PRIMARY KEY AUTO_INCREMENT,
    project_name VARCHAR(150) NOT NULL,
    budget DECIMAL(15,2) NOT NULL,
    status VARCHAR(50) NOT NULL
);

CREATE TABLE Assignment (
    assignment_id INT PRIMARY KEY AUTO_INCREMENT,
    employee_id VARCHAR(10) NOT NULL,
    project_id INT NOT NULL,
    role VARCHAR(50) NOT NULL,
    bonus_amount DECIMAL(10,2),
    FOREIGN KEY (employee_id) REFERENCES Employee(employee_id),
    FOREIGN KEY (project_id) REFERENCES Project(project_id)
);

-- Chèn dữ liệu --

INSERT INTO Department VALUES
('D001','Information Technology','Floor 4, Building A'),
('D002','Human Resources','Floor 2, Building B'),
('D003','Finance & Accounting','Floor 3, Building A'),
('D004','Marketing & Sales','Floor 5, Building C'),
('D005','Research & Development','Floor 6, Building D');

INSERT INTO Employee VALUES
('E001','Nguyen Minh Anh','anh.nm@company.com','0912345678','2022-01-15','D001'),
('E002','Tran Thi Thanh','thanh.tt@company.com','0923456789','2021-05-20','D002'),
('E003','Pham Hoang Nam','nam.ph@company.com','0934567890','2023-03-10','D001'),
('E004','Le Thu Thao','thao.lt@company.com','0945678901','2020-11-25','D003'),
('E005','Vu Duc Cuong','cuong.vd@company.com','0956789012','2024-02-01','D005');
INSERT INTO Project (project_name, budget, status) VALUES
('ERP System Upgrade',500000,'Active'),
('Mobile App Launch',250000,'Pending'),
('Annual Financial Audit',100000,'Completed'),
('Market Expansion Asia',800000,'Active'),
('AI Research Pilot',150000,'Pending');

INSERT INTO Assignment (employee_id, project_id, role, bonus_amount) VALUES
('E001',1,'Manager',2000),
('E002',2,'Developer',1700),
('E003',3,'Developer',1500),
('E004',4,'Tester',1200),
('E005',5,'Tester',1000);

-- Cập nhật và xoá --

UPDATE Department
SET location = 'Landmark Tower, HCM City'
WHERE department_id = 'D003';

UPDATE Project
SET budget = budget * 1.2,
    status = 'Active'
WHERE project_id = 1;

DELETE a
FROM Assignment a
JOIN Project p ON a.project_id = p.project_id
WHERE a.bonus_amount < 1200
  AND p.status = 'Completed';

-- Truy vấn dữ liệu cơ bản --

SELECT project_id, project_name
FROM Project
WHERE budget > 300000 AND status = 'Active';

SELECT full_name, email, phone_number
FROM Employee
WHERE full_name LIKE '%Anh%';

SELECT employee_id, full_name, hire_date
FROM Employee
ORDER BY hire_date DESC;

SELECT *
FROM Employee
ORDER BY hire_date ASC
LIMIT 3;

SELECT employee_id, full_name
FROM Employee
LIMIT 2 OFFSET 2;

-- Truy vấn dữ liệu nâng cao --

SELECT e.employee_id, e.full_name, d.department_name
FROM Employee e
JOIN Department d ON e.department_id = d.department_id;

SELECT d.department_name, e.employee_id
FROM Department d
LEFT JOIN Employee e ON d.department_id = e.department_id;

SELECT status, SUM(budget) AS total_budget
FROM Project
GROUP BY status;
SELECT e.full_name,
       d.department_name,
       p.project_name,
       a.role,
       a.bonus_amount
FROM Assignment a
JOIN Employee e ON a.employee_id = e.employee_id
JOIN Department d ON e.department_id = d.department_id
JOIN Project p ON a.project_id = p.project_id;













