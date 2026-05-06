create database department;
use department;

-- Bảng Khoa
CREATE TABLE Departments (
	Dept_ID INT PRIMARY KEY,
	Dept_Name VARCHAR(100)
);

-- Bảng Hóa đơn (Kết nổi bệnh nhân và khoa)
CREATE TABLE Invoices (
	Invoice_ID INT PRIMARY KEY,
	Patient_ID INT,
	Dept_ID INT,
	Amount DECIMAL(10, 2)
);

-- Chèn dữ liệu mâu
INSERT INTO Departments VALUES 
(1, 'Nội' ), 
(2, 'Ngoại' );

INSERT INTO Invoices VALUES 
(101, 1, 1, 500.00), 
(102, 2, 1, 300.00), 
(103, 3,2, 1000.00);

create view Department_Revenue_View as
	select d.dept_name,count(i.dept_id) as total_patients, sum(i.amount) as total_amount
    from Departments d
    join Invoices i ON d.dept_id = i.dept_id
    group by d.dept_id;
    
select * from Department_Revenue_View;

update Department_Revenue_View
set total_amount = 9999
where dept_name = 'Ngoại';

-- Lỗi: The target table Department_Revenue_View of the UPDATE is not updatable	0.016 sec

