# SALES SQL PROJECT 💰


## Overview 📊 and Analysis 🔍


The core objective of this SQL project is to transform raw transactional data into actionable business intelligence through a structured Retail Sales Analysis. Utilizing a ten-point query framework, the project examines product performance, customer demographics, and temporal trends to provide a data-driven understanding of the business landscape. The foundation of this work rests on the retail_sales table, which catalogs transactions by date, time, customer attributes (gender, age), product details (category, quantity, price), and financial metrics (COGS, total sale).
The analytical process began with a crucial focus on data integrity. The provided SQL script incorporates a robust data cleaning step, which uses a DELETE statement to remove any transactions missing key metric values (e.g., gender, category, quantity, total_sale). This ensures that all subsequent aggregations and calculations are based solely on complete and valid sales records. The analytical approach then employed standard and advanced SQL functions, including SUM(), AVG(), COUNT(DISTINCT), GROUP BY, and window functions like RANK() OVER (PARTITION BY...), allowing for sophisticated segmentation and time-based comparative analysis.

## Key Questions❓
Q.1: Write a SQL query to find the total sales for each category.

Q.2: Write a SQL query to find the maximum, minimum, and average age of customers.

Q.3: Write a SQL query to find the total sales of each gender.

Q.4: Write a SQL query to find the total sales of each gender in each category.

Q.5: Write a SQL query to find transactions with a total sale greater than 1000.

Q.6: Write a SQL query to find the total number of transactions made by each gender in each category.

Q.7: Write a SQL query to calculate the average sale for each month and find the best-selling month in each year.

Q.8: Write a SQL query to find the top 5 customers based on the highest total sales.

Q.9: Write a SQL query to find the number of unique customers who purchased items from each category.

Q.10: Write a SQL query to create each shift (Morning, Afternoon, Evening) and the number of orders in each.


## Tools Used 🛠
MYSQL


## Key Insights 💡

## 1. Product Performance & Portfolio Strategy
Electronics is the Revenue King 👑: The Electronics category generates the highest total sales, making it the primary financial driver for the business. Focus should be on maximizing unit quantity and margin in this category.

Clothing is the Acquisition Engine: The Clothing category attracts the highest number of unique customers, indicating its effectiveness as a customer acquisition tool. This category should be leveraged for cross-selling into higher-margin products.

## 2. Customer Demographics & Value
Female Customers are the Primary Revenue Driver: Female customers contribute a slightly higher proportion of total sales (approximately 52.5%), particularly in high-value categories. Marketing and promotions should be strategically targeted toward this demographic.

Targeted Loyalty is Essential: The identification of a small group of Top 5 customers based on total sales highlights the significant impact of high-value individuals. A dedicated loyalty and retention program for these customers is critical.

Mature Market Focus: The customer base has a notable average age (around 41 years), suggesting that product assortment and messaging should align with the preferences and buying power of a mature market segment.

### 3. Temporal & Operational Efficiency
November is the Peak Sales Month: The highest average sale value occurs in November, signaling a critical annual period (likely due to holidays or major promotions). Resources and inventory must be fully allocated to maximize revenue during this month.

Morning Shift is Mission-Critical ☀️: The vast majority of sales transactions are completed during the Morning shift (before 12 PM). Daily operational planning, staffing, and promotional efforts must be heavily prioritized in the morning to capture the peak sales volume.


## Conclusion ✅
The retail sales analysis project successfully provides a clear, data-driven picture of the business's performance. The findings indicate that Electronics sales, driven primarily by female customers in the morning, are the core engine of profitability. The company should focus on increasing high-value transactions in the crucial November period and structure its daily operations to maximize sales during the peak morning hours.
