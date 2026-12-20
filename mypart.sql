drop  database universit;
create database university ;
use university;
create table studentledger(
     symbol_number int primary key,
     name varchar(50),
     gpa int not null);
select * from studentledger;
insert studentledger values(123345,'MANDIP',4);
insert studentledger values(12346,'SANDIP',2);
insert studentledger values(12347,'RUPESH',3);
select * from studentledger;
create database if not exists helphand;
drop database if exists helphand;
show databases ;
use university ;
show tables ;
create database amazon ;

use amazon ;
create table employee (
         id int primary key ,
         name varchar(12),
         salary double );
		insert into employee(id,name , salary) values
        (12346,"prstis",56796.90),
        (34563,"mandip koiri",567890.098),
        (567843,"rupa sharma",5678904.987);
select * from employee;
use university ;
drop table employee ;

