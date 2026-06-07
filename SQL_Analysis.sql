--Total number of requests
select count(*) as total_requests
from uber_request_analysis;

--Status Distribution
select status, count(*)
from uber_request_analysis 
group by status;

--pickup point demand
select pickup_point, count(*) as total_requests
from uber_request_analysis 
group by pickup_point;

--driver assignment
select count(*) as driver_assigned_requests
from uber_request_analysis 
where driver_assigned = 1;

select count(*) as driver_not_assigned_requests
from uber_request_analysis 
where driver_assigned = 0;

--peak request hour
select hour, count(*) as total_requests
from uber_request_analysis 
group by hour
order by total_requests desc
limit 10;

--requests by workday
select weekday, count(*) as Total_requests
from uber_request_analysis 
group by weekday
order by total_requests desc;

--requests by time slot
select time_slot, count(*) as total_records
from uber_request_analysis
group by time_slot 
order by total_records desc;

--number of cancelled requests for each pickup point
select pickup_point, count(*)
from uber_request_analysis 
where status = 'Cancelled'
group by pickup_point;

-- number of requests for each pickup point where no cars available
select pickup_point, count(*) as total_requests
from uber_request_analysis 
where driver_assigned = 0
group by pickup_point;

--request complete rate
select (count(*)*100/6745)as request_completed_rate
from uber_request_analysis
where LOWER(status) = 'trip completed';

--driver assignment rate
select count(*)*100/6745 as Driver_assigned_rate
from uber_request_analysis 
where driver_assigned = 1;

--average trip duration
select round(AVG(trip_duration_min)) as average_trip_duration
from uber_request_analysis
where LOWER(status) = 'trip completed';

--longest trips
select *
from uber_request_analysis 
where trip_duration_min is not null
order by trip_duration_min desc
limit 10;

--hourly cancellation
select hour, count(*) as total_cancelled_requests 
from uber_request_analysis 
where LOWER(status) = 'cancelled'
group by hour 
order by total_cancelled_requests desc;

--hourly no car availability
select hour, count(*)as total_requests_cars_unavailable
from uber_request_analysis 
where lower(status) = 'no cars available'
group by hour
order by total_requests_cars_unavailable desc;

--hourlu requests
select hour, count(*)as total_requests
from uber_request_analysis 
group by hour;

