create database  transaction ;
use transaction ;
create table payments(customer_id int primary key,
					  customer varchar(20),
                      mode varchar(30),
                      city varchar(15));
insert into payments (customer_id,customer,mode,city) values 
					 (101,"mandip koiri", "netbanking","parasi"),
					 (102,"kismat ali", "credit card"," mini pakistan"),
					 (103,"akash gupta", "credit card","bishnupura"),
					 (104,"josep rozbilla", "debit card","saptari"),
					 (105,"rupesh sharma", "credit card","sudhurpaschim"),
					 (106,"susmita tharu", "netbanking","pachpeda"),
					 (107,"muskan jaiswal", "debit card","bhairawa"),
					 (108,"gayatri chaudhary", "netbanking","phokharapali"),
					 (109,"bandhana chaudhary", "credit card","jitpur"),
					 (110,"neha sonar", "debit card","bishnupura");
select * from payments ;
select customer, count(mode)
from payments
group by customer ;
                      
                      

