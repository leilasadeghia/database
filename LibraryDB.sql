-- Leila Sadeghi
-- دیتابیس کتابخونه

create database LibraryDB
go
use LibraryDB
go

create table Writer (
  id int identity(1,1) primary key,
  name nvarchar(100) not null,
  country nvarchar(50)
)

create table Book (
  id int identity(1,1) primary key,
  title nvarchar(150) not null,
  writer_id int foreign key references Writer(id),
  pub_year int,
  mojodi int default 1
)

create table Member (
  id int identity(1,1) primary key,
  name nvarchar(100) not null,
  phone varchar(15),
  join_date date default getdate()
)

create table Amanat (
  id int identity(1,1) primary key,
  book_id int foreign key references Book(id),
  member_id int foreign key references Member(id),
  start_date date default getdate(),
  end_date date
)
go

-- داده های نمونه
insert into Writer (name, country) values
(N'هوشنگ مرادی کرمانی', N'ایران'),
(N'محمود دولت آبادی', N'ایران'),
(N'جورج اورول', N'انگلستان')

insert into Book (title, writer_id, pub_year, mojodi) values
(N'قصه های مجید', 1, 1979, 4),
(N'کلیدر', 2, 1978, 2),
(N'1984', 3, 1949, 3),
(N'مزرعه حیوانات', 3, 1945, 5)

insert into Member (name, phone, join_date) values
(N'زهرا احمدی', '09121110022', '2026-10-05'),
(N'علی موسوی', '09123330044', '2026-11-12'),
(N'نرگس جلالی', '09125550066', '2026-12-01')

insert into Amanat (book_id, member_id, start_date, end_date) values
(1, 1, '2026-12-05', NULL),
(2, 2, '2026-12-08', '2026-12-18'),
(3, 3, '2026-12-15', NULL)
go

-- چند تا کوئری ساده
select Book.title, Writer.name as writer_name, Book.mojodi
from Book
join Writer on Book.writer_id = Writer.id

select Member.name, Book.title, Amanat.start_date
from Amanat
join Member on Amanat.member_id = Member.id
join Book on Amanat.book_id = Book.id
where Amanat.end_date is null
