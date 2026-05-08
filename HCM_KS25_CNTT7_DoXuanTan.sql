create database company_db;
use company_db;

create table department(
	dept_id int primary key auto_increment not null,
    dept_name varchar(100) not null,
    location varchar(100)
);

create table employee(
	emp_id int primary key auto_increment not null,
	emp_name varchar(100) not null,
	gender int  default 1,
    birth_date date,
    salary decimal(18,2),
    dept_id int,
    foreign	key (dept_id) references department(dept_id) on update cascade
);

create table project(
	project_id int primary key auto_increment not null, 
	project_name varchar(150),
	emp_id int,
    foreign key (emp_id) references employee(emp_id),
	start_date date default(current_date),
	end_date date
);

alter table employee
add email varchar(100) unique;


alter table project
modify  project_name  varchar(200);


insert into department(dept_name, location)
values
('IT', 'Ha Noi'),
('HR', 'HCM'),
('MARKETING', 'DA NANG');

insert into employee(emp_name, gender, birth_date, salary, dept_id, email )
values
('Nguyen Van A', 1 , '1990-01-15' , 1500, 1, 'a@gmail.com'),
('Tran Thi B', 0 , '1995-05-20', 1200, 1, 'b@gmail.com'),
('Le Minh C', 1 , '1988-10-10' , 2000, 2, 'c@gmail.com'),
('Pham Thi D', 0 , '1992-12-05' , 1800, 3, 'd@gmail.com');


insert into project(project_name, emp_id, start_date, end_date )
values
('Website Redesign', 1 , '2024-01-01', '2024-06-01' ),
('Recruitment System', 3 , '2024-02-01', '2024-08-01' ),
('Marketing Campaign', 4 , '2024-03-01', null );

