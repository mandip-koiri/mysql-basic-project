create  database company ;
create database if not exists company ;
use company ;
create table departments(
department_id int primary key,
department_name varchar(50)); 
select * from departments;
insert into departments (department_id , department_name) values
						(0008,"IT"),
                        (0007,"HR"),
                        (0006,"MARKETING"),
						(0005,"MANAGER");

CREATE TABLE EMPOLYEE(
EMPOLYEE_ID INT PRIMARY KEY, 
EMPOLYEE_NAME VARCHAR(50),
GENDER VARCHAR(10),
ADDRESS VARCHAR(100),
JOINING DATE,
departments_id INT, 
FOREIGN KEY(departments_id) 
references departments(department_id));
use  EMPOLYEE ;
INSERT  INTO EMPOLYEE (EMPOLYEE_ID,EMPOLYEE_NAME,GENDER,ADDRESS,JOINING ,DEPARTMENTS_ID) VALUES 
					( 1 ,"MANDIP KOIRI","MALE","NEPAL","2029-04-12",0008),
					( 2,"RUPESH SHARMA","MALE","INDIA","2019-03-14",0005),
                    ( 3,"SOFIA ANSARI","FEMALE","PAKISTAN","2028-08-21",0006),
                    ( 4,"SANDY","MALE","AFGANISTAN","2029-05-17",0007),
                    ( 5,"SUSILA MAURYA","FEMALE","NEPAL","2030-04-12",0008);
			
create table salary(
empolyee_id int ,foreign key(empolyee_id) references empolyee(empolyee_id),
EMPOLYEE_NAME VARCHAR(50),
EMPOLYEE_BANKACCOUNT VARCHAR(50));
INSERT INTO SALARY (EMPOLYEE_ID,EMPOLYEE_NAME,EMPOLYEE_BANKACCOUNT) VALUES 
                   (1,"MANDIP KOIRI","NEPAL BANK LIMITED"),
                   (2,"RUPESH SHARMA","SBI"),
                   (3,"SOFIA ANSARI","PAKISTAN GAREEB BANK"),
                   (4,"SANDY","AFGANISTAN POKKIE BANK"),
                   (5,"SUSILA","NIC ASIA");

                    
SELECT * FROM SALARY ; 
SELECT * FROM  EMPOLYEE ;
SELECT * FROM EMPOLYEE where (gender = "female" AND ADDRESS = "NEPAL") ;
select empolyee_id,empolyee_name from empolyee ;


                    
                    

