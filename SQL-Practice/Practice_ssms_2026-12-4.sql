use AERODB;

select name as Tablename from  sys.tables;

select * from Flight;

select * from aircraft;

--Display passengers who have made at least one booking.

select
    PassengerID,
    FirstName,
    LastName
from Passengers
where PassengerID IN
(
    select PassengerID
    from Booking
);

--Find passengers who have made a payment greater than ₹15,000
select
    PassengerID,
    FirstName,
    LastName
from Passengers
where PassengerID IN
(
    select PassengerID
    from Booking
    where BookingID IN
    (
        select BookingID
        from Payment
        where Amount > 15000
    )
);

--Find passengers who have made a payment greater than ₹15,000
select P.PassengerID,
    P.FirstName + ' ' + P.LastName as PassengerName,
    sum(PY.Amount) as TotalAmountSpent
from Passengers P
inner join Booking B
    on P.PassengerID = B.PassengerID
inner join Payment PY
    on B.BookingID = PY.BookingID
group by
    P.PassengerID,
    P.FirstName,
    P.LastName
having sum(PY.Amount) >
(
    select avg(Amount)
    from Payment
);

--Find flights having more bookings than the average number of bookings per flight
with FlightBookings as
(
    select
        F.FlightID,
        F.FlightNumber,
        count(B.BookingID) as TotalBookings
    from Flight F
    left join Booking B
        on F.FlightID = B.FlightID
    group by
        F.FlightID,
        F.FlightNumber
)
select *
from FlightBookings
where TotalBookings >
(
    select avg(TotalBookings)
    from FlightBookings
);

--Find passengers who have made bookings
select *
from Passengers P
where exists
(
    select 1
    from Booking B
    where B.PassengerID = P.PassengerID
);

--Index
create index Booking_FlightID_IX
on Booking(FlightID);

select *
from Booking
where FlightID = 101;

--index passengerid
create index Booking_PassengerID_IX
on Booking(PassengerID);

exec sp_helpindex 'Booking';

drop index Booking_PassengerID_IX
on Booking;
