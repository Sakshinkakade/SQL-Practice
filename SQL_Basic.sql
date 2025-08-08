create table book(bno int primary key,title varchar(10),author varchar(20),price int check(price>0),yp number);
insert into book values(101,'dreams','mr.Raj',150,2017);
insert into customerbook values(12,102,2);
insert into customerbook values(13,101,3);
insert into customerbook values(14,103,1);
insert into customerbook values(15,106,4);
select * from customerbook;

select title from book where author='mr.Gadhave';

alter table customer add emailID varchar2(20);

select * from customer where addr='mumbai';

select author,title from book order by author;

select count(book.bno),cname from customer,book,customerbook where customer.cid=customerbook.cid and book.bno=customerbook.bno and book.bno>3 group by cname;

select book.title from book,customer,customerbook where customer.cid=customerbook.cid and book.bno=customerbook.bno and yp=2019 and price between 100 and 200;

update book set title='DBMS'where author='Mr. Talore';
SQL> select * from book;

 