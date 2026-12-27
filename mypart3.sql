create  database company ;
create database if not exists company ;
use company ;
create table departments(
department_id int primary key,
department_name varchar(50)); 
select * from departments;
insert into departments (department_id , department_name) values (0008,"IT"),
(0007,"HR"),(0006,"MARKETING"),(0005,"MANAGER");

CREATE TABLE EMPOLYEE(
EMPOLYEE_ID INT PRIMARY KEY,
EMPOLYEE_NAME VARCHAR(50),
GENDER VARCHAR(10),
ADDRESS VARCHAR(100),
JOINING DATE,
DEPARTMENTS_ID INT FOREIGN KEY(DEPARTMENTS)references departments(department_id));
