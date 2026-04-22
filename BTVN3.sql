create database ordersdb;
use ordersdb;
-- tạo bảng customer
create table customers(
	customer_id int primary key,
    fullname varchar(20) not null,
    email varchar(50) not null unique
);
-- tạo bảng order
create table orders(
	order_id int primary key,
    order_date timestamp default current_timestamp,
    order_total decimal(18,2) not null check(order_total >= 0),
	customer_id int not null,
    foreign key (customer_id) references customers(customer_id)
);

drop table customers;
drop table orders;


