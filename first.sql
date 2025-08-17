create database db_sample; #this is the code to create DB
create database if not exists db_sample;

use db_sample;

create table student(rollno int not null,name varchar(20) not null,age int,course varchar(15)not null);

select * from student;
insert into student value(1,"sabith",22,"data science");

insert into student values(2,"ravi",21,"data science"),(3,"raju",20,"data analytics");

insert into student(name,rollno,age,course) value("jibin",4,20,"financial");

create table employee(emp_id int not null,name varchar(20),age int,dept varchar(15)default "IT",salary int);
insert into employee value(1,"sabith",22,"sales",1000);
select * from employee;
insert into employee value(1,"jibin",22,"",1000);
insert into employee(emp_id,name,age,salary)value(2,"anand",21,6000);


create table employee2(emp_id int not null,name varchar(20),age int,dept varchar(15)default "IT",
salary int not null,check (age>=18),check (salary>=10000 ));
select * from employee2;

insert into employee2 value(1,"sabith",22,"sales",10000);

#create table employee(emp_id int not null primary key,name varchar(20),
#age int,dept varchar(15)default "IT",salary int);


describe employee2; #to get info of the table
alter table employee2 modify emp_id int primary key;

select name , dept from employee2;
select * from employee2 where dept = "Finnance";
select * from employee2 where dept = "Sales";
select * from employee2 where dept != "Sales";
select * from employee2 ;
insert into employee2 values (4,"Raju",34,"Finance",25000),(5,"Rajan",34,"Sales",35000),(6,"Rahul",34,"IT",24000),(8,"Ravi",28,"Sales",25660);
select * from employee2 where Age >30;
select * from employee2 where Age <30;
select * from employee2 where Age between 27 and 30;
select * from employee2 where dept in ("Nurse", "IT", "Hospitality");
select * from employee2 where dept = "Finance" or Age = 34;
select * from employee2 where dept = "Finance" and Age = 34;
select * from employee2 order by salary;
select * from employee2 order by salary desc;

select * from employee2 order by age limit 1;
select * from employee2 order by age limit 1;
select * from employee2 order by age limit 2;
select * from employee2 order by age limit 3;
select * from employee2 order by age limit 3,5;
select * from employee2;
select * from employee2 order by salary limit 1;
select * from employee2 order by salary desc limit 1 ;
select * from employee2 where name like "_a%";
select * from employee2 where name like "r%";
select * from employee2 where name like "%i%";

select dept ,avg(salary) from employee2 group by dept;
select * from employee2;
INSERT INTO employee2 (emp_id, name, age, dept, salary)
VALUES
(101, 'Alice', 25, 'HR', 35000),
(102, 'Bob', 28, 'IT', 45000),
(103, 'Charlie', 30, 'Finance', 50000),
(104, 'David', 26, 'IT', 40000),
(105, 'Eva', 29, 'Sales', 38000),
(106, 'Frank', 35, 'Finance', 60000),
(107, 'Grace', 31, 'HR', 42000),
(108, 'Hannah', 27, 'IT', 47000),
(109, 'Ian', 33, 'Sales', 52000),
(110, 'Jack', 24, 'IT', 36000),

(111, 'Kevin', 29, 'IT', 48000),
(112, 'Laura', 32, 'IT', 53000),
(113, 'Mike', 27, 'IT', 41000),
(114, 'Nina', 26, 'IT', 39000),

(115, 'Oscar', 34, 'Finance', 61000),
(116, 'Pam', 30, 'Finance', 55000),
(117, 'Quinn', 28, 'Finance', 47000),
(118, 'Ravi', 36, 'Finance', 65000),

(119, 'Sophia', 29, 'Sales', 42000),
(120, 'Tom', 31, 'Sales', 46000),
(121, 'Uma', 26, 'Sales', 40000),
(122, 'Victor', 33, 'Sales', 52000),


(123, 'Wendy', 27, 'Hospitality', 35000),
(124, 'Xander', 30, 'Hospitality', 37000),
(125, 'Yara', 25, 'Hospitality', 34000),
(126, 'Zack', 28, 'Hospitality', 39000);

select * from employee2;
select dept ,avg(salary) from employee2 group by dept;
select dept,max(salary) from employee2 group by dept;
select dept,min(age) from employee2 group by dept;
select dept, count(*) from employee2 group by dept;
select dept,max(age) as `Maximum age` from employee2 group by dept;
select dept,max(age) as "Maximum Age" from employee2 group by dept;

select dept ,avg(salary) from employee2 group by dept having avg(salary)>40000;
select dept,sum(salary) from employee2 group by dept;

select dept,round(avg(salary),2) from employee2 group  by dept;
use db_sample;
select dept,round(avg(salary),2) as `Average Salary` from employee2 group  by dept;


update employee2 set salary = 19000 where id =101;
update employee2 set dept = "IT" where emp_id = 101;
update employee2 set dept = "Advertisment" where emp_id in (102,103);
select * from employee2;

update employee2 set dept = "HR" where name= "Bob";

set sql_safe_updates = 0;

update employee2 set dept = "HR" where name= "Bob";

set sql_safe_updates = 1;

alter table employee2 add column Place varchar(15) default "Kochi";
alter table employee2 add column email varchar(20) after name;
update employee2 set email ="sabith@gmail.com" where emp_id=1;select * from employee2;

alter table employee2 drop column email;
alter table employee2 rename column emp_id to id;
desc employee2;

alter table employee2 modify salary bigint;
alter table employee2 drop primary key;
alter table employee2 modify id int primary key;
alter table employee2 add primary key(id);

delete from employee2 where id = 102;
select * from employee2;

#drop table
#drop database

select * from employee2 where salary >
(select avg(salary) from employee2);

select name , dept from employee2 where dept = (select dept from employee2 where name = "Kevin");

select name, dept from employee2 where (dept, salary) in (select dept, salary from employee2 where name = "Kevin");






use db_sample;
delimiter $$
create procedure show_employees()
begin
select * from employee2;
end $$
delimiter ;

call show_employees;

delimiter $$
create procedure show_id( in emp_id int)
begin
 select * from employee2 where id = emp_id;
 end $$
 delimiter ;
 

 call show_id(1);
 
 
DELIMITER $$
CREATE PROCEDURE insert_employee(IN emp_id INT,IN emp_name VARCHAR(30),IN age INT,IN dept VARCHAR(20),IN salary INT)
BEGIN
    INSERT INTO employee2 (emp_id, name, age, dept, salary)
    VALUES (emp_id, emp_name, age, dept, salary);
END $$
DELIMITER ;

### homeworkk ^^


create table department(dept_id int primary key auto_increment,
dept_emp_name varchar(20),location varchar (30));
insert into department(dept_emp_name,location)
values("Finance","Kollam"),("Hospitality","Ernakulam"),
("Nurse","Kanjirappally"),("IT","Palakkad"),("EEE","Pala");
select*from department;
drop table employee;
create table employee(id int primary key auto_increment ,emp_name
varchar(50) not null,dept_id int,salary decimal(10,2),place varchar(20),foreign key
(dept_id) references department (dept_id));
insert into employee(dept_id,emp_name,salary,place) values
(1,"gouri",500000,"kollam"),(2,"fathima",400000,"kollam"),(3,"sreekutty",400000,"E
KM"),(1,"balu",600000,"EKM"),(2,"sandra",300000,"WYD"),(2,"fahad",800000,"kolla
m"),(3,"parvathy",700000,"WYD");

select * from employee;

#join

select e.emp_name,d.dept_emp_name,d.location from employee e
inner join department d on e.dept_id = d.dept_id;

select e.emp_name,d.dept_emp_name,d.location from employee e
left join department d on e.dept_id = d.dept_id;

select e.emp_name,d.dept_emp_name,d.location from employee e
right join department d on e.dept_id = d.dept_id;

select e.emp_name,d.dept_emp_name,d.location from employee e
left join department d on e.dept_id = d.dept_id
union
select e.emp_name,d.dept_emp_name,d.location from employee e
right join department d on e.dept_id = d.dept_id;

#self join
select a.emp_name as emp1, b.emp_name as emp2, a.dept_id
from employee a join employee b 
on a.dept_id = b.dept_id
and a.id != b.id;  #can use <> also

#cross join
select e.emp_name,d.dept_emp_name
from employee e
cross join department d;

#transactions

start transaction;
insert into employee(dept_id, emp_name, salary, place) values
(1,"Anu",500000,"Kollam"),(2,"Vidhu",400000,"Kollm");
select * from employee;
update employee set salary = salary + 5000 where id = 5;
select * from employee;
rollback;                   ###ROLLBACK
select * from employee;
update employee set salary = salary + 5000 where id = 3;
commit;                  ######COMMIT

####SAVEPOINT

start transaction;
insert into employee(dept_id,emp_name,salary,place) values
(1,"Vini",500000,"Kollam"),(2,"Rose",400000,"Kollam");
savepoint sp2;
update employee set salary = salary + 5000 where id = 11;
select * from employee;
rollback to sp2;
select * from employee;
commit;


create database