create database db_bookstore;
use db_bookstore;

create table books (book_id int Primary key auto_increment, title varchar(100) not null, author varchar(50) not null, genre varchar(30) default "General", price decimal(8,2) not null , stock_qty int default 0, check ( price > 0.0 ));
drop table books;
create table orders (order_id int primary key auto_increment,
		book_id int , customer_name varchar(50) not null,
        order_date date not null, quantity int not null,
        check (quantity > 0),
        foreign key (book_id) references books (book_id));
        
INSERT INTO books (title, author, genre, price, stock_qty) VALUES
('This Is', 'Ram', 'Fiction', 500, 10),
('That Is', 'Sita', 'Comedy', 300, 5),
('Here It Is', 'James', 'Drama', 800, 15),
('Look There', 'Rahul', 'Fiction', 600, 8),
('Above', 'Raju', 'History',300, 12);

INSERT INTO orders (book_id, customer_name, order_date, quantity) VALUES
(1, 'Kumar', '2025-09-01', 2),
(2, 'Anjali', '2025-09-03', 1),
(3, 'Irfan', '2025-09-05', 3),
(4, 'Reddy', '2025-09-07', 1),
(5, 'Arjun', '2025-09-10', 2);

select title,author,price from books;
select * from books where genre = "Fiction" and price < 500;
select * from books order by price desc limit 3;
select genre ,avg(price) as avg_price from books group by genre;
select * from books where price > (select avg(price) from books);

use db_bookstore;
select customer_name,order_date from orders;
select title from books;

select a.customer_name, b.title,a.order_date from orders a
right join books b on a.book_id = b.book_id;

select a.customer_name , (b.price*a.quantity) as total from orders a
inner join books b on a.book_id = b.book_id;

select * from books where title like "T%";

create view high_stock_books as select * from books where stock_qty > 10;
select * from high_stock_books;

delimiter $$
create procedure get_cust_orders(in cust_name varchar(50))
begin
	select a.customer_name, b.title,a.order_date from orders a
	inner join books b on a.book_id = b.book_id
    where a.customer_name = cust_name ;
end $$ 
delimiter;

drop procedure get_cust_orders;
call get_cust_orders( "Anjali" );


