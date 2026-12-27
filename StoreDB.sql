-- Leila Sadeghi
-- دیتابیس فروشگاهی

create database StoreDB
go
use StoreDB
go

create table Category (
  id int identity(1,1) primary key,
  name nvarchar(50) not null
)

create table Product (
  id int identity(1,1) primary key,
  name nvarchar(100) not null,
  cat_id int foreign key references Category(id),
  price decimal(12,0) not null,
  mojodi int default 0
)

create table Customer (
  id int identity(1,1) primary key,
  name nvarchar(100) not null,
  phone varchar(15),
  address nvarchar(200)
)

create table Orders (
  id int identity(1,1) primary key,
  customer_id int foreign key references Customer(id),
  order_date date default getdate(),
  status nvarchar(30)
)

create table OrderItem (
  id int identity(1,1) primary key,
  order_id int foreign key references Orders(id),
  product_id int foreign key references Product(id),
  tedad int not null,
  price decimal(12,0) not null
)
go

-- داده های نمونه
insert into Category (name) values
(N'لپ تاپ'),
(N'موبایل'),
(N'لوازم جانبی')

insert into Product (name, cat_id, price, mojodi) values
(N'لپ تاپ ایسوس', 1, 32000000, 5),
(N'لپ تاپ لنوو', 1, 27500000, 3),
(N'گوشی سامسونگ A55', 2, 24000000, 10),
(N'ماوس لاجیتک', 3, 750000, 20),
(N'کیبورد تسکو', 3, 1850000, 8)

insert into Customer (name, phone, address) values
(N'سارا محمدی', '09121112233', N'تهران'),
(N'رضا کریمی', '09123334455', N'اصفهان'),
(N'مریم حسینی', '09125556677', N'شیراز')

insert into Orders (customer_id, order_date, status) values
(1, '2026-12-02', N'تحویل شده'),
(2, '2026-12-06', N'ارسال شده'),
(3, '2026-12-12', N'در حال بررسی')

insert into OrderItem (order_id, product_id, tedad, price) values
(1, 1, 1, 32000000),
(1, 4, 2, 750000),
(2, 3, 1, 24000000),
(3, 5, 1, 1850000)
go

-- چند تا کوئری ساده
select Product.name, Category.name as category, Product.price, Product.mojodi
from Product
join Category on Product.cat_id = Category.id

select Orders.id, Customer.name, Orders.order_date, sum(OrderItem.tedad * OrderItem.price) as total
from Orders
join Customer on Orders.customer_id = Customer.id
join OrderItem on Orders.id = OrderItem.order_id
group by Orders.id, Customer.name, Orders.order_date
