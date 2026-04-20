create database ss5btth2;
use ss5btth2;
create table employees(
empId int primary key,
empName varchar(50) not null,
salary decimal(10,2) not null,
deptId int not null,
phone char(10) not null unique
);
insert into employees (empId,empName,salary,deptId,phone)
values
(101,'Nguyễn Thị Mai',800,1,'0901112233'),
(102,'	Trần Văn Hùng',400,2,'0912223344'),
(103,'Lê Hoàng Phúc',1500,1,'0923334455'),
(104,'Nguyễn Tuấn Anh',2500,3,'0934445566'),
(105,'Phạm Trà My',600,2,'0945556677');

select * from employees where salary > 800;

select * from employees where salary between 500 and 1500;

select * from employees where deptId in (1,3);

select * from employees where empName like '%Nguyễn%';

select empId,empName,salary,
case
when salary < 500 then 'Thực tập'
when salary < 1000 then 'Nhân viên'
when salary < 2000 then 'Trưởng nhóm'
else 'Quản lý'
end as salaryLevel
from employees;
