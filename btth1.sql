create database bang;
use bang;

CREATE TABLE Departments (
    DeptId INT PRIMARY KEY,
    DeptName VARCHAR(50)
);
CREATE TABLE Employees (
    EmpId INT PRIMARY KEY,
    EmpName VARCHAR(100),
    DeptId INT,
    FOREIGN KEY (DeptId) REFERENCES Departments(DeptId)
);
INSERT INTO Departments (DeptId, DeptName) VALUES
(1, 'IT'),
(2, 'Sales'),
(3, 'Marketing');
INSERT INTO Employees (EmpId, EmpName, DeptId) VALUES
(101, 'Nguyễn Văn Tuấn', 1),
(102, 'Trần Mai Phương', 1),
(103, 'Lê Quốc Bảo', NULL);
SELECT * FROM Departments;
SELECT * FROM Employees;

select * from Employees
INNER join Departments
on Employees.DeptId = Departments.DeptId;

select * from Employees
left join Departments
on Employees.DeptId = Departments.DeptId;
select * from Employees
right join Departments
on Employees.DeptId = Departments.DeptId;
