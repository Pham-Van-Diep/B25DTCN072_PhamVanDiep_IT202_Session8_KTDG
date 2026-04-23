create database KT_1;
use KT_1;

-- Bảng Department (Phòng ban)
create table Department (
	dept_id int not null primary key auto_increment,
    dept_name varchar(100) not null,
    location varchar(100)
);

-- Bảng Employee (Nhân viên)
create table Employee (
	emp_id int not null primary key auto_increment,
    emp_name varchar(100) not null,
    gender int default 1,
    birth_date date,
    salary decimal(10,2),
    dept_id int not null,
    foreign key (dept_id) references Department(dept_id) on update cascade
);

--  Bảng Project (Dự án)
create table Project (
	project_id int not null primary key auto_increment,
    project_name varchar(150) not null,
    emp_id int not null,
    start_date date default (current_date),
    end_date date,
    foreign key (emp_id) references Employee(emp_id) 
);

-- Thêm cột
alter table Employee
add column email varchar(100) unique;

-- Sửa kiểu dữ liệu
alter table Project
modify project_name varchar(200);

-- Thêm ràng buộc
alter table Project 
add constraint DK check(end_date > start_date);

-- Thêm mới dữ liệu bảng Department
INSERT INTO Department (dept_id, dept_name, location)
VALUES 
    (1, 'IT', 'Ha Noi'),
    (2, 'HR', 'HCM'),
    (3, 'Marketing', 'Da Nang');
    
-- Thêm mới dữ liệu bảng Employee 
INSERT INTO Employee (emp_id, emp_name, gender, birth_date, salary, dept_id, email)
VALUES 
    (1, 'Nguyen Van A', 1, '1990-01-15', 1500, 1, 'a@gmail.com'),
    (2, 'Tran Thi B', 0, '1995-05-20', 1200, 1, 'b@gmail.com'),
    (3, 'Le Minh C', 1, '1988-10-10', 2000, 2, 'c@gmail.com'),
    (4, 'Pham Thi D', 0, '1992-12-05', 1800, 3, 'd@gmail.com');
    
-- Thêm mới dữ liệu bảng Project
INSERT INTO Project (project_id, project_name, emp_id, start_date, end_date)
VALUES 
    (101, 'Website Redesign', 1, '2024-01-01', '2024-06-01'),
    (102, 'Recruitment System', 3, '2024-02-01', '2024-08-01'),
    (103, 'Marketing Campaign', 4, '2024-03-01', NULL);
    
-- Cập nhật dữ liệu
update Employee
set salary = salary + 200
where dept_id = 1;

-- Cập nhật dữ liệu
update Project
set end_date = '2024-12-31'
where end_date is null;

-- Xóa dữ liệu
delete from Project 
where start_date < '2024-02-01';

-- CASE & AS
select emp_name, email,
	case
		when gender = 1 then 'Nam'
        when gender = 0 then 'Nữ'
	else 'KHAC'
    end as gender_name
from Employee;

-- Hàm hệ thống
select upper(emp_name), year(now()) - year(birth_date) from Employee;

-- INNER JOIN
select Employee.emp_name, Employee.salary, Department.dept_name 
from Employee
inner join Department on Employee.dept_id = Department.dept_id;

-- ORDER BY & LIMIT
select * from Employee
order by salary desc
limit 2;

-- GROUP BY & HAVING
select dept_id, count(emp_id) from Employee
group by dept_id
having count(emp_id) >= 2;

-- Scalar Subquery
select emp_name, salary from Employee
where salary > (select avg(salary) from Employee);

-- IN Operator Subquery
select * from Employee
where emp_id in (select emp_id from Project);

-- Correlated Subquery
SELECT e1.emp_name, e1.salary, e1.dept_id
FROM Employee AS e1
WHERE e1.salary = (
    SELECT MAX(e2.salary)
    FROM Employee AS e2
    WHERE e2.dept_id = e1.dept_id
);
