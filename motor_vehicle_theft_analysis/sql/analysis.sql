select * from vehicles_cleaned limit 10;


--what is stolen most often ?
select vehicle_type,count(*) as thefts,round(count(*)*100.0/sum(count(*)) OVER(),1) as pct_thefts
from vehicles_cleaned
group by vehicle_type
order by count(*) desc;
--stationwagon had the highest(20.8%),saloon(18.7%),hatchback(14.1%),trailer(12.8%),utility(10.2%)etc

--where do thefts happen
select * from locations ;
select l.location_id,l.region,count(v.vehicle_id) as thefts,l.population,round(count(v.vehicle_id)*100000.0/l.population,1) as thefts_per_100k
from vehicles_cleaned v
left join locations l on l.location_id = v.location_id
group by l.region,l.population,l.location_id
order by count(v.vehicle_id) desc;

--auckland has the highest count (1633) and gisborne has the highest rate per polution of 100000 (335.9)

--when do thefts happen
select strftime('%Y-%m',date_stolen) as year_month,count(*) as thefts,round(count(*)*100.0/sum(count(*)) over(),1) as pct_thefts
from vehicles_cleaned
group by strftime('%Y-%m',date_stolen)
order by count(*) desc
;
--most thefts happened in 2022-03 (1050) which was 23.1% of the total thefts ,then 2022-02(761) which was 16.8%

--which makes and model years show up the most

select m.make_name,count(*) as thefts,round(count(*)*100.0/sum(count(*)) over(),1) as pct_thefts
from vehicles_cleaned v
left join make_details_cleaned m on m.make_id = v.make_id
where m.make_category = 'Manufacturer'
group by m.make_name
order by count(*) desc;
-- toyota shows up the most with 715 thefts which is 18.6% followed by nissan with 482thefts which is 12.6% then mazda with 429(11.2%)

select model_year,count(*) as thefts,round(count(*)*100.0/sum(count(*)) over(),1) as pct_thefts
from vehicles_cleaned
where model_year is not null 
group by model_year
order by count(*) desc
limit 10;
--2005 had the most with 345 thefts which is 7.6% then 2006 with 330(7.3%),2007 with 250(5.5%)etc