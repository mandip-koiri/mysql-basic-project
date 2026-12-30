create database school ;
create table student(roll_no int primary key,
					 name varchar(15),
                     marks int not null,
                     grade varchar(3),
                     city varchar(15));
create table department (id int primary key,
						name varchar(50));
insert into department(id , name) values 
					( 101,"IT"),
                    ( 121,"DEAN"),
                    ( 105,"ADDMISSION SHELL"),
                    ( 178,"HOD"),
                    ( 180,"FACULTY");
update department 
set id = 102
where  id = 105 ;
select * from department ;
create table teacher (id int primary key,
						name varchar(50),
                        department_id int, foreign key(department_id)
                        references department(id)
                        on update cascade
                        on delete cascade);
insert into teacher (id,name,department_id) values
                   (1000,"mukul sir",105),
                   (1001,"sipra mam",105),
                   (1002,"jessi",178),
                   (1003,"sugandha mam",121),
                   (1004,"kopila mam",105),
                   (1005,"ajit tomar",178),
                   (1006,"preeti mam",101),
                   (1007,"anshita dhoot",180),
                   (1008,"kapli bhardawa",101),
                   (1009,"rohit rolls",105);
select  * from teacher ;

use school ;
insert into student (roll_no,name,marks,grade,city) values
					(101,"kuldeep",83,"B","parasi"),
                    (102,"mandeep",97,"A","karnali"),
                    (103,"sandeep",67,"C","bagmati"),
                    (104,"santosh",50,"D","lumbini"),
                    (105,"sudip",87,"B","kathmandu"),
                    (106,"pradeep",83,"B","sudhur"),
                    (107,"kohli",91,"A","london"),
                    (108,"abhishek",41,"E","maharasta");
select * from student ;
select city , count(name)
from student 
where  grade =  "B"
group by city 
having max(marks) >= 80 
order by city asc ;
SET SQL_SAFE_UPDATES = 0 ;
update student
set grade = "A"
where marks between 80 and 90 ;
delete from student 
where marks  <= 50 ;



                    

