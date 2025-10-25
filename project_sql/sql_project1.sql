create database sql_project;
use sql_project;
CREATE TABLE retail_sales
            (
                transaction_id INT PRIMARY KEY,	
                sale_date DATE,	 
                sale_time TIME,	
                customer_id	INT,
                gender	VARCHAR(15),
                age	INT,
                category VARCHAR(15),	
                quantity	INT,
                price_per_unit FLOAT,	
                cogs	FLOAT,
                total_sale FLOAT
            );
SET GLOBAL local_infile = 1;

select * from retail_sales order by sale_date;
SELECT 
    COUNT(*) 
FROM retail_sales;      

-- Data cleaning

select * from retail_sales where  transaction_id is null;
select * from retail_sales where  sale_date is null;
select * from retail_sales where  customer_id is null;
select * from retail_sales where  gender is null;
select * from retail_sales where  age is null;
select * from retail_sales where  category is null;
select * from retail_sales where  quantity is null;
select * from retail_sales where  price_per_unit is null;
select * from retail_sales where  cogs is null;
select * from retail_sales where  total_sale is null;

SET SQL_SAFE_UPDATES = 0;

DELETE FROM retail_sales
WHERE 
    transaction_id IS NULL
    OR
    sale_date IS NULL
    OR 
    sale_time IS NULL
    OR
    gender IS NULL
    OR
    category IS NULL
    OR
    quantity IS NULL
    OR
    cogs IS NULL
    OR
    total_sale IS NULL;
    
-- Data Exploration

-- How many sales we have?
SELECT COUNT(*) as total_sale FROM retail_sales;

-- How many uniuque customers we have ?

SELECT COUNT(DISTINCT customer_id) as total_sale FROM retail_sales;

-- Data Analysis & Business Key Problems & Answers

-- My Analysis & Findings
-- Q.1 Write a SQL query to retrieve all columns for sales made on '2022-11-05
-- Q.2 Write a SQL query to retrieve all transactions where the category is 'Clothing' and the quantity
--     sold is more than 10 in the month of Nov-2022
-- Q.3 Write a SQL query to calculate the total sales (total_sale) for each category.
-- Q.4 Write a SQL query to find the average age of customers who purchased items from the 'Beauty' category.
-- Q.5 Write a SQL query to find all transactions where the total_sale is greater than 1000.
-- Q.6 Write a SQL query to find the total number of transactions (transaction_id) made by each 
--     gender in each category.
-- Q.7 Write a SQL query to calculate the average sale for each month. Find out best selling month in each year
-- Q.8 Write a SQL query to find the top 5 customers based on the highest total sales 
-- Q.9 Write a SQL query to find the number of unique customers who purchased items from each category.
-- Q.10 Write a SQL query to create each shift and number of orders (Example Morning <=12, 
-- Afternoon Between 12 & 17, Evening >17)



--  Q.1 Write a SQL query to retrieve all columns for sales made on '2022-11-05
Select * from retail_sales where sale_date = '2022-11-05';

-- Q.2 Write a SQL query to retrieve all transactions where the category is 'Clothing' and the quantity
--     sold is more than 3 in the month of Nov-2022
select * from retail_sales where category = 'clothing' and quantity > 3 and 
sale_date between '2022-11-01' and '2022-11-30';

-- Q.3 Write a SQL query to calculate the total sales (total_sale) for each category.
select sum(total_sale),category from retail_sales group by category;

-- Q.4 Write a SQL query to find the average age of customers who purchased items from the 'Beauty' category.
select round(avg(age),0) as average_age from retail_sales where category = 'beauty';

-- Q.5 Write a SQL query to find all transactions where the total_sale is greater than 1000.
select * from retail_sales where total_sale > 1000;

-- Q.6 Write a SQL query to find the total number of transactions (transaction_id) made by each 
--     gender in each category.
select count(transaction_id),gender,category from retail_sales group by gender,category;

-- Q.7 Write a SQL query to calculate the average sale for each month. Find out best selling month in each year
SELECT *
FROM 
(    
SELECT 
   YEAR (sale_date) as year,
   MONTH (sale_date) as month,
    AVG(total_sale) as avg_sale,
    RANK() OVER(PARTITION BY year(sale_date) ORDER BY AVG(total_sale) DESC) as ranks 
    from  retail_sales
GROUP BY 1, 2
) as t1
WHERE ranks = 1;


-- Q.8 Write a SQL query to find the top 5 customers based on the highest total sales 
select customer_id,sum(total_sale) as sale_sum from retail_sales group by customer_id order by sale_sum desc limit 5;

-- Q.9 Write a SQL query to find the number of unique customers who purchased items from each category.
select count(distinct(customer_id)) as count_customers,category from retail_sales group by category;
select * FROM retail_sales; 
-- Q.10 Write a SQL query to create each shift and number of orders (Example Morning <=12, 
-- Afternoon Between 12 & 17, Evening >17)
with hourly_sale as 
(select *,
    CASE 
    when hour(sale_time) < 12 then 'morning'  
    when hour(sale_time) between 12 and 17 then 'afternoon'
    else 'evening'
    end as shift
    from retail_sales)
    select count(transaction_id),shift as total_order from hourly_sale group by shift;








  