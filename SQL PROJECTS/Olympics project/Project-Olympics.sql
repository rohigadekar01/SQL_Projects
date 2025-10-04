-- SQL PROJECT
use atheletes;

create table olympics(
ID int ,
Name varchar(255),
Sex	varchar(255),
Age	int,
Height	int ,
Weight	int ,
Team varchar(255),
NOC	varchar(255),
Games varchar(255) ,
Year int ,
Season	varchar(255),
City	varchar(255),
Sport	varchar(255),
Event	varchar(255),
Medal varchar(255)
);
show variables like 'secure_file_priv';

load data infile "C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/Olympics.csv"
into table olympics
fields terminated by ','
enclosed by '"'
lines terminated by '\r\n'
ignore 1 rows;
-- 1. Show how many medal counts present for entire data
select * from olympics;
select count(*) from olympics where Medal != "Nomedal";
-- 2. Show count of unique sports present in Olympics
select count(distinct sport) from olympics;

-- 3. Show how many different medals won by team India
select count(*) medal from olympics where 
medal <>'Nomedal' and team ="India"
group by medal;


-- 4. Show event wise medals won by India show from highest to lowest medals won in order
select * from olympics;
select event,count(*) as count_medal from olympics
where team = "India" and medal != 'Nomedal'
group by event
order by count_medal desc;


-- 5. Show event wise medals won by India in order of year
select event,year,count(*) as count_medal from olympics
where team = "India" and medal != 'Nomedal'
group by event,year
order by year ;


-- 6. show country who won maximum medals.
select * from olympics ;
select team,medal ,count(*) as total_medal from olympics where medal != 'NoMedal' group by team order by total_medal desc limit 1;

-- 7.show top 10 countries who won max gold
select * ,count(*) as total_gold from olympics where medal = "gold" group by team  order by total_gold desc limit 10;


--  8. show in which year did United states won most gold medal
select team,year,count(team)as total_no_of_gold from olympics where team ='United States' and medal = 'gold' group by year order by total_no_of_gold desc limit 1;



-- 9. In which sports United States has most medals.
select * from olympics;
select team,sport,count(*) as total_medals from olympics where team ='United States' and medal!='nomedal' group by sport order by total_medals desc limit 1 ;


-- 10. Find top three players who won most medals along with their sports and country
select * from olympics ;
select Name ,sport,team,count(*) as total_medal from olympics where medal != 'nomedal' group by name order by total_medal desc limit 3;

-- 11. Find player with most gold medals in cycling along with his country.
select * from olympics ;
select name ,sport,team,count(*)as total_medal  from olympics where sport='cycling' and medal ='gold' group by name,sport,team order by total_medal desc limit 1;


-- 12.Find player with most medals (Gold+Silver+Bronze) in Basketball also show his country.
select name ,sport,team,count(*) as total_medal from olympics where medal !='nomedal' and sport='Basketball' group by name order by total_medal desc limit 1;

-- 13. Find out the count of different medals of the top basketball player Teresa Edwards
select name,sport,medal ,count(*)as total_medal from olympics where name="Teresa Edwards" and medal!="nomedal" group by medal ;



-- 14. Find out medals won by male,female each year , Export this data and plot graph in excel
select name ,sex,year,medal,count(*) as total_medal from olympics where medal!='nomedal' group by sex,year;

