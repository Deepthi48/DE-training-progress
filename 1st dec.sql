use AERODB;

select name as Tablename from  sys.tables;

select * from Flight;

select * from aircraft;

insert into aircraft ( Air_id, Air_name, capacity) values(1, 'Boeing 737', 180),
(2, 'Airbus A320', 220),
(3, 'Boeing 777', 350),
(4, 'Airbus A350', 300);

alter table Aircraft
alter column Air_name varchar(50);

select * from Flight;
select * from Aircraft;
select * from Booking;

--flight occupancy report

select
    F.FlightID,
    F.FlightNumber,
    F.SourceCity,
    F.DestinationCity,
    A.Air_name,
    count(B.BookingID) as TotalPassengers
from  Flight F
inner join Aircraft A
    on F.Air_id = A.Air_id
left join Booking B
    on F.FlightID = B.FlightID
group by
    F.FlightID,
    F.FlightNumber,
    F.SourceCity,
    F.DestinationCity,
    A.Air_name;

select
    F.FlightID,
    F.FlightNumber,
    count(B.BookingID) as TotalPassengers
from Flight F
left join Booking B
    ON F.FlightID = B.FlightID
group by
    F.FlightID,
    F.FlightNumber
having count(B.BookingID) < 5;

--top spending passengers

create table payment
(
    paymentid int identity(1,1) primary key,
    bookingid int not null,
    amount decimal(10,2),
    paymentdate date,

    foreign key (bookingid)
    references booking(bookingid)
);

insert into payment (bookingid, amount, paymentdate)
values
(1, 12000, '2026-11-24'),
(2, 18000, '2026-11-24'),
(3, 25000, '2026-11-24'),
(4, 15000, '2026-11-24');

select * from payment;

select
    p.passengerid,
    p.firstname,
    p.lastname,
    b.bookingid,
    py.amount
from passengers p
inner join booking b
    on p.passengerid = b.passengerid
inner join payment py
    on b.bookingid = py.bookingid;

select
    p.passengerid,
    p.firstname + ' ' + p.lastname as passengername,
    count(b.bookingid) as totalbookings,
    sum(py.amount) as totalamountspent
from passengers p
inner join booking b
    on p.passengerid = b.passengerid
inner join payment py
    on b.bookingid = py.bookingid
group by
    p.passengerid,
    p.firstname,
    p.lastname

order by totalamountspent desc;

--having sum(py.amount) > 20000;