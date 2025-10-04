-- Load the data into the database via Table data import wizard 

-- use database 
use painting;

-- Handling empty values 
UPDATE canvas
SET height = NULL
WHERE height = '';

-- show tables
Select * from artist;

-- Joining Tables:
-- 1. Retrieve the full name of artists along with the names of the museums where their works are displayed.
select artist.full_name,museum.name as museum_name,  work.name as work_name 
from work 
inner join museum
on work.museum_id=museum.museum_id
inner join artist
on work.artist_id=artist.artist_id;


-- 2. Group By and Count:
-- How many works does each artist have in the database? Display the artist's full name along with the count of their works, ordered by the count in descending order.
select count(work.work_id) as work_count,artist.full_name from artist 
left join work
on work.work_id=artist.artist_id
group by artist.artist_id,artist.full_name
order by work_count desc;



-- 3. Order By and Limit:
-- List the top 5 museums with the highest number of works displayed in the database, along with their respective counts.
select museum.name as museum_name ,count(work.work_id) as work_count from museum left join work
on work.museum_id=museum.museum_id
group by museum.museum_id,museum.name 
order by work_count desc
limit 5;




-- 4. Join, Order By, and Limit:
-- Display the names and styles of the works along with the corresponding museum names, ordered by the museum name in ascending order. Limit the results to 10.
select * from museum;
select * from work;
select work.name as work_name , work.style,museum.name as museum_name from work 
inner join museum on work.museum_id = museum.museum_id
order by museum.name
limit 10;




-- 5.Join, Group By, and Sum:
-- Show the total sale price for each artist's works. Display the artist's full name along with the total sale price, ordered by the total sale price in descending order.
select * from work;
select * from artist;
select * from product_size;

select sum(product_size.sale_price) as total_price, artist.full_name as artist_name from work 
inner join artist
on work.artist_id = artist.artist_id
inner join product_size
on product_size.work_id=work.work_id
group by artist.artist_id,artist.full_name
order by total_price desc;

select sum(product_size.sale_price) as total_price,artist.full_name as artist_name
from work 
inner join artist
on work.artist_id=artist.artist_id
inner join product_size
on product_size.work_id=work.work_id
group by artist.artist_id,artist.full_name
order by total_price desc;
 




-- 6. Join, Group By, and Having:
-- List artists who have more than 3 works in the database, along with the count of their works.
select * from artist;
select * from work;
select artist.artist_id , work.work_id,count(work.work_id) as workcount from artist 
Right join work 
on 
artist.artist_id=work.artist_id
group by artist.artist_id
having workcount>3;



-- 7. Join, Where, and Order By:
-- Retrieve the names of works and their corresponding artists' full names for works that have a sale price smaller than their regular price. 
select * from work;
select * from artist;
select * from product_size;

select product_size.sale_price, product_size.regular_price ,work.name,artist.full_name from work
inner join artist on
work.artist_id=artist.artist_id
inner join product_size
on work.work_id=product_size.work_id 
where product_size.sale_price < product_size.regular_price;




-- 8. Join, Group By, and Average:
-- Calculate the average height and width of the artworks in the database. Display the average height and width.
select * from artist;
select * from canvas;
select avg(height)as avg_height ,avg(width) as avg_width from canvas;




-- Join, Group By, and Max:
-- 9 Find the maximum sale price among all the works in each museum. Display the museum name along with the maximum sale price.
select * from work;
select * from artist;
select * from product_size;
select * from museum;

select museum.name ,max(product_size.sale_price) from work
inner join product_size
on product_size.work_id=work.work_id
inner join museum
on museum.museum_id=work.museum_id
group by museum.name;



-- Join, Group By, and Concatenate:
-- 10. Concatenate the first name and last name of artists along with their nationality, separated by a comma. 
-- Display the concatenated string along with the count of works by each artist, ordered by the count in descending order.
select * from artist;
select * from work;
select  concat(artist.first_name,",",artist.last_name,",",artist.nationality)as full_name_and_nationality ,count(work.artist_id ) as count_of_work from artist 
inner join work 
on artist.artist_id=work.artist_id
group by artist.artist_id
order by count_of_work desc;


