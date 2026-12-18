
USE hotel_db;

-- Here the table of the costumers will be create
create table Customers (
    customer_id int auto_increment primary key,
    first_name varchar(50) not null,
    last_name varchar(50) not null,
    email  varchar(100) not null unique,
    cellphone_number varchar(20),
    country varchar(50)
    );

-- Here the different rooms that the hotel offers
create table room_types ( 
    room_type_id int auto_increment primary key,
    type_name varchar(50) not null,
    price_per_night decimal(10,2) not null,
    capabilities int not null
    );


create table Rooms (
    room_id int auto_increment primary key,
    room_number varchar(10) not null unique,
    floor int,
    room_type_id int,
    foreign key (room_type_id) references room_types(room_type_id)
    );


create table Bookings (
    booking_id int auto_increment primary key,
    customer_id int,
    room_id int,
    check_in date not null,
    check_out date not null,
    booking_status varchar(20) default 'confirmed',
    foreign key (customer_id) references Customers(customer_id),
    foreign key (room_id) references Rooms(room_id)
    );

-- Here the payment methods, and as a foreign key is booking_id
create table payments (
    payment_id int auto_increment primary key,
    booking_id int,
    payment_date date not null,
    amount decimal(10,2) not null,
    payment_method varchar(30),
    foreign key (booking_id) references bookings(booking_id)
    );

-- Here the data will be add from the diferent clasifications--

insert into customers (customer_id, first_name, last_name, email, cellphone_number, country)Values
(17, 'Steven', 'Sagert', 'stevensasa@gmail.com', '+49 17263639', 'Germany'),
(18, 'Juan', 'Guerra', 'juangrraelmormon@gmail.com', '+49 789012','Ecuador'),
(19, 'Samatha', 'Mulbahuer', 'samymulbah@gmail.com', '+49 1256789', 'Peru'),
(20, 'Shirel', 'Torrez', 'shirelamaaduki@gmail.com', '+49 7678802', 'Bolivia');


insert into room_types (room_type_id, type_name, price_per_night, capabilities)Values
(80, 'Single_room', 50, 1),
(81, 'Twin', 100, 2),
(82, 'Triple', 150, 3),
(83, 'Familiar', 200, 4);

insert into rooms (room_number, floor, room_id)Values
('365', 1, 80),
('364', 2, 81),
('366', 3, 82),
('367', 4, 83);

insert into bookings (customer_id, room_id, check_in, check_out, booking_status)Values
(17, 80, '2026-03-28', '2026-04-10', 'confirmed'),
(17, 81, '2027-05-22', '2027-05-27', 'confirmed'),
(18, 81, '2026-10-20', '2026-11-11', 'confirmed'),
(19, 82, '2026-12-16', '2027-01-08', 'confirmed'),
(20, 83, '2026-05-22', '2026-12-06', 'confirmed');


insert into payments (booking_id, payment_date, amount, payment_method)Values
(1, '2026-03-01', 650.00, 'cash'),
(2, '2026-10-20', 2200.00, 'bank transfer'),
(3, '2026-12-15', 3450.00, 'paypal'),
(4, '2026-05-15', 40000.00, 'credit card'),
(5, '2027-05-20', 700.00, 'bank transfer');

show tables;



--- Here the code will be continue includes with some different way to add, delete or change things on the code ---

-- Here you can see the select costumers with have from different countries --
select * from Customers where country = 'Bolivia';


-- Here depens on which date u want to see show up the costumers and the reservations they made --
select * from Bookings where check_in >= '2026-12-16'

-- Update is used to modify data
update Bookings set booking_status = 'cancelled' where booking_id = 2;  -- Here I try to use to cancelled the second booking
update rooms set room_type_id = 80 where room_id = 80;
update rooms set room_type_id = 81 where room_id = 81;
update rooms set room_type_id = 82 where room_id = 82;
update rooms set room_type_id = 83 where room_id = 83;

-- On this case delete is use for delet all data we want --
delete from Bookings where booking_status = 'cancelled';

-- With this code we can unit the users which have a boonking
select c.first_name, c.last_name, b.check_in, b.check_out, b.booking_status
from Bookings b
join Customers c on b.customer_id = c.customer_id;

-- Count how many bookings there are --
select count(*) as total_bookings from Bookings;

-- On this section we can see how much money was paid --
select sum(amount) as total_revenue from payments;


-- Here shows the sum and the totals on each method payment --
select payment_method, sum(amount) as total
from payments 
group by payment_method;

-- Here we can see the users with more than one reservation --
select c.first_name, c.last_name, count(b.booking_id) as total_bookings
from Customers c
join Bookings b on c.customer_id = b.customer_id 
group by c.customer_id, c.first_name, c.last_name 
having count (b.booking_id) > 1;


-- Here we can see the average price per night --
select avg(price_per_night) as price_average from room_types;

select room_id, room_number, room_type_id from Rooms; 

select * from rooms;