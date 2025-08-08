create table employee(eno int primary key,name varchar(20),skill varchar(20) not null,payrate int check(payrate>0));

insert into employee values(1,'Rghav','manager',23000);

insert into employee values(2,'Mane','waiter',23000);

insert into employee values(3,'Priya','ceo',23000);

insert into employee values(4,'Abhay','chef',23000);

select * from employee;

create table position(pno int primary key,skill varchar(20),eno int references employee);

insert into position values(201,'mg',1);
insert into position values(203,'ceo',2);
insert into position values(202,'wt',3);
insert into position values(205,'wdf',4);
insert into position values(204,'whd',2);
SQL> select * from position;

create table ep(epno int primary key,eno int references employee,pno int references position);

insert into ep values(11,1,201);
insert into ep values(12,2,202);
insert into ep values(13,2,203);
insert into ep values(14,3,202);
insert into ep values(15,1,204);
select * from ep;

select name,skill from employee order by name;
update position set pno=220 where skill='mg';
select * from position;

select name,payrate from employee;
select employee.name,employee.skill from employee,position,ep where employee.eno=ep.eno and position.pno=ep.pno and position.pno=201 and employee.skill not in('waiter');

select name from employee,position,ep
where employee.eno=ep.eno and position.pno=ep.pno and employee.skill='chef';

select name,employee.skill from employee,position,ep where employee.eno=ep.eno and position.pno=ep.pno group by employee.skill,name;

Update payrate of employees to 20000 whose skill is waiter.

update employee set payrate=20000 where skill='waiter';

select * from employee;

 