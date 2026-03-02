create database sql_project3;

drop table if exists retail_sales;
create table retail_sales(
    transactions_id	int primary key,
    sale_date	date ,
    sale_time	time ,
    customer_id int  ,
	gender	varchar(50) ,
    age	int ,
    category	varchar(50),
    quantiy int,
	price_per_unit float,
	cogs	float,
    total_sale float
)

select * from retail_sales;

select count(*) from retail_sales;

-- Data Cleaning--
SELECT * FROM retail_sales
WHERE transactions_id IS NULL;

SELECT * FROM retail_sales
WHERE sale_date IS NULL;

SELECT * FROM retail_sales
WHERE sale_time IS NULL;

DELETE FROM retail_sales
WHERE 
    transactions_id IS NULL
    OR
    sale_date IS NULL
    OR 
    sale_time IS NULL
    OR
    gender IS NULL
    OR
    category IS NULL
    OR
    quantiy IS NULL
    OR
    cogs IS NULL
    OR
    total_sale IS NULL;
    
    SELECT COUNT(*)
FROM retail_sales
WHERE 
    transactions_id IS NULL
    OR sale_date IS NULL
    OR sale_time IS NULL
    OR gender IS NULL
    OR category IS NULL
    OR quantiy IS NULL
    OR cogs IS NULL
    OR total_sale IS NULL;

select  count(distinct customer_id) as total_customer from retail_sales;

select  count(distinct category) as total_category from retail_sales;
select  distinct (category) as total_category from retail_sales;

-- Q.1 Write a SQL query to retrieve all columns for sales made on '2022-11-05
select * from retail_sales 
where sale_date='2022-11-05';

-- Q.2 Write a SQL query to retrieve all transactions where the category is 'Clothing' and the quantity sold is more than 10 in the month of Nov-2022
select * from retail_sales
where category='Clothing' 
and DATE_FORMAT(sale_date, '%Y-%m') = '2022-11'
and quantiy>10;

-- Q.3 Write a SQL query to calculate the total sales (total_sale) for each category.
select category ,sum(total_sale) as total_sales ,
count(*) as total_orders from retail_sales
group by category;

-- Q.4 Write a SQL query to find the average age of customers who purchased items from the 'Beauty' category.
select  category , convert (avg(age) , unsigned)as avg_age from retail_sales
where category='Beauty';


-- Q.5 Write a SQL query to find all transactions where the total_sale is greater than 1000.
select * from retail_sales 
where total_sale>1000;

-- Q.6 Write a SQL query to find the total number of transactions (transaction_id) made by each gender in each category.
select count(transactions_id), gender,category from retail_sales
group by gender,category;


-- Q.7 Write a SQL query to calculate the average sale for each month. Find out best selling month in each year.
select * from(
select 
extract(year from sale_date )as  Year,
extract(month from sale_date) as Month ,
avg(total_sale) as avg_sale,
rank() over (partition by extract(year from sale_date ) order by avg(total_sale) desc ) as top_rank
from retail_sales
group by 1,2)  as t1 
where top_rank=1;


-- Q.8 Write a SQL query to find the top 5 customers based on the highest total sales 
select customer_id, sum(total_sale) as max_sale  from retail_sales 
group by customer_id
order by sum(total_sale) desc
limit 5;


-- Q.9 Write a SQL query to find the number of unique customers who purchased items from each category.
select category , count( distinct customer_id) as unique_customer from retail_sales
group by category;

-- Q.10 Write a SQL query to create each shift and number of orders (Example Morning <=12, Afternoon Between 12 & 17, Evening >17)

with hourly_sale as (
select case
when extract( hour from sale_time) <12 then 'morning'
when extract( hour from sale_time) between 12 and 17 then 'afternoon'
else  'evening'
end as shift 
from retail_sales)
select shift , count(*) as total_orders  from hourly_sale
group by shift;


 -- Find the minimum and maximum age of customers.
 select max(age) ,min(age) from retail_sales;
 
  -- Find how many transactions were made by customers aged between 20 and 30
  select count(transactions_id) , age from retail_sales
  where age between 20 and 30
  group by age;
  
  -- Find the percentage contribution of each category to total revenue.
    select category ,
  sum(total_sale) *100.0 / sum(sum(total_sale))over()  as revenue from retail_sales
 group by category;
  
  -- Find total revenue generated in each year.
  select 
  extract(year from sale_date ) as sale_year,
  sum(total_sale) as total_revenue ,
  rank() over (order by sum(total_sale) desc ) as revnue_rank
  from retail_sales
  group by extract(year from sale_date );
  
  -- Find the peak sales shift (Morning / Afternoon / Evening) that generates highest revenue.
  with hourly_sale as (
    select
  case 
  when extract(hour from sale_time ) <12 then 'morning'
  when extract(hour from sale_time ) between 12 and 17 then 'afternoon'
  else 'evening'
  end as shift ,
  total_sale
  from retail_sales)
  select sum(total_sale) as total_revenue  , shift  from hourly_sale
  group by shift  
  order by total_revenue desc 
  limit 1 ;
  
  