create database session07;
use session07;

-- bài 1
create table customers (
id int primary key,
name varchar(255),
email varchar(255)
);

create table orders (
id int primary key,
customer_id int,
order_date date,
total_amount decimal(10,2)
);

insert into customers (id, name, email) values
(1, 'Nguyễn Văn A', 'a@gmail.com'),
(2, 'Trần Thị B', 'b@gmail.com'),
(3, 'Lê Văn C', 'c@gmail.com'),
(4, 'Phạm Thị D', 'd@gmail.com'),
(5, 'Hoàng Văn E', 'e@gmail.com'),
(6, 'Đỗ Thị F', 'f@gmail.com'),
(7, 'Vũ Văn G', 'g@gmail.com');

insert into orders (id, customer_id, order_date, total_amount) values
(1, 1, '2025-01-01', 2000000),
(2, 1, '2025-01-05', 1500000),
(3, 2, '2025-01-10', 3000000),
(4, 3, '2025-01-12', 1200000),
(5, 5, '2025-01-15', 5000000),
(6, 5, '2025-01-20', 2500000),
(7, 6, '2025-01-22', 1800000);

select *from customers where id in (select customer_id from orders);

-- bài 2
create table products (
id int primary key,
name varchar(255),
price decimal(10,2)
);

create table order_items (
order_id int,
product_id int,
quantity int
);

insert into products (id, name, price) values
(1, 'Laptop Dell', 15000000),
(2, 'Chuột Gaming', 500000),
(3, 'Bàn phím cơ', 1200000),
(4, 'Màn hình LG', 3500000),
(5, 'Tai nghe Sony', 900000),
(6, 'Webcam Logitech', 1800000),
(7, 'USB 64GB', 300000);

insert into order_items (order_id, product_id, quantity) values
(1, 1, 1),
(1, 2, 2),
(2, 3, 1),
(3, 4, 2),
(4, 5, 3);

select id, name, email from customers where id in (select customer_id from orders);
select id, name, price from products where id in (select product_id from order_items);
select id, customer_id, order_date, total_amount from orders where total_amount > (select avg(total_amount) from orders);
select name, (select count(*) from orders o where o.customer_id = customers.id) as so_luong_don from customers;
select id, name, email from customers where id = (select customer_id from orders group by customer_id order by sum(total_amount) desc limit 1);
select id, name, email from customers where id in (select customer_id from orders group by customer_id having sum(total_amount) >
(select avg(total_spent) from (select sum(total_amount) as total_spent from orders group by customer_id) t));
