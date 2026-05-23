CREATE DATABASE ecommerce_dashboard;
use ecommerce_dashboard
drop database ecommerce_dashboard;

create table sales(
row_id int,
order_id varchar(50),
order_date date,
ship_date date,
ship_mode varchar(50),
customer_id varchar(50),
customer_name varchar(50),
segment varchar(50),
country varchar(50),
city varchar(50), 
state varchar(50),
postal_code int,
region varchar(50),
product_id varchar(50),
category varchar(50),
sub_category varchar(50),
product varchar(50),
sales float,
quantity int,
profit float,
discount float
);


select * from [Ecommerce-Sales-Dashboard];

---TOP 10 sales---
SELECT TOP 10 *
FROM [Ecommerce-Sales-Dashboard];

---total sales--
select sum(sales) as total_sales
from [Ecommerce-Sales-Dashboard];

--count sales--
SELECT COUNT(*)
FROM [Ecommerce-Sales-Dashboard];

---total profit
select sum(profit) as total_profit
from [Ecommerce-Sales-Dashboard];

--sales by region in order
select region, sum(sales) as total_sales
from [Ecommerce-Sales-Dashboard]
group by region
order by total_sales desc;

--sales by catogory
select category, sum(sales) as total_sales
from [Ecommerce-Sales-Dashboard]
group by category
order by total_sales desc;

--top 19 products
select top 10 product_name, sum(sales) as total_sales
from [Ecommerce-Sales-Dashboard]
group by product_name
order by total_sales desc;


--top 10 customers
select top 10 customer_name, sum(sales) as total_sales
from [Ecommerce-Sales-Dashboard]
group by customer_name
order by total_sales desc;

--monthly sales trends
select month(order_date) as month_number,sum(sales) as total_sales
from [ecommerce-sales-dashboard]
group by month(order_date)
order by sum(sales) desc;

--region wise profit
SELECT region,SUM(profit) AS total_profit
FROM [Ecommerce-Sales-Dashboard]
GROUP BY region
ORDER BY total_profit DESC;


