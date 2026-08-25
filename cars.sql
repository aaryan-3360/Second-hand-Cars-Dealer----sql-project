create schema cars;
use cars;

-- read data --
SELECT * FROM cars.cars;

-- total cars to get acount of total --
select count(*) from cars ; 

-- how many cars available in 2023
select count(*) from cars where year ='2023';

-- cars available in 2020,2021,2022 --
select year,count(*) from cars where year in (2020,2021,2022) group by year;

-- Total of all cars by year.
select year,count(*) from cars group by year;

-- how many diesel cars will there be in 2020?
select count(*) as Diesel_cars from cars where  fuel='Diesel' and year='2020';

-- how many petrol cars will ther be in 2020
select count(*) as Petrol_cars from cars where  fuel='Petrol' and year='2020';

-- print all the fuel cars coming by all year
select year,count(*) from cars where fuel='Petrol' group by year;
select year,count(*) from cars where fuel='Diesel' group by year;
select year,count(*) from cars where fuel='CNG' group by year;

-- manager sail there were more than 100 cars in a year, which year
select year, count(*) from cars group by year having count(*) >100;

-- all cars count detail between 2015 and 2023 
select count(*) from cars where year between 2015 and 2023;  
