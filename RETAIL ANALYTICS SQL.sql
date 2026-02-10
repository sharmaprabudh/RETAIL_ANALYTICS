USE RETAIL_DATA;
TRUNCATE TABLE cc_data;

LOAD DATA LOCAL INFILE 'F:/data analytics/capstone projects/Retail_Analytics_Dataset/cc_data.csv'
INTO TABLE cc_data
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'  -- Note: Windows CSVs usually need \r\n
IGNORE 1 LINES;
SELECT COUNT(*) FROM cc_data;
SELECT * FROM marketing_campaign
#### Calculate the total number of customer encounters in the marketing campaign data ###
SELECT COUNT(*) AS total_customer_encounters
FROM marketing_campaign;
##### Identify the top 10 most purchased products in the dataset, such as Wines, Meat Products, etc ##
SELECT product, total_amount
FROM (
    SELECT 'Wines' AS product, SUM(MntWines) AS total_amount FROM marketing_campaign
    UNION ALL
    SELECT 'Fruits', SUM(MntFruits) FROM marketing_campaign
    UNION ALL
    SELECT 'Meat Products', SUM(MntMeatProducts) FROM marketing_campaign
    UNION ALL
    SELECT 'Fish Products', SUM(MntFishProducts) FROM marketing_campaign
    UNION ALL
    SELECT 'Sweet Products', SUM(MntSweetProducts) FROM marketing_campaign
    UNION ALL
    SELECT 'Gold Products', SUM(MntGoldProds) FROM marketing_campaign
) AS product_totals
ORDER BY total_amount DESC
LIMIT 10;
## Find the count of response values ##
SELECT Response, COUNT(*) AS response_count
FROM marketing_campaign
GROUP BY Response;
##Determine the distribution of customers based on their education level and marital status
SELECT 
    Education,
    Marital_Status,
    COUNT(*) AS customer_count
FROM marketing_campaign
GROUP BY Education, Marital_Status
ORDER BY Education, customer_count DESC;
### Identify the average income of customers who participated in the marketing campaign ###
SELECT 
    AVG(Income) AS average_income
FROM marketing_campaign
WHERE Response = 1;
### Calculate the total number of promotions accepted by customers in each campaign
SELECT 
    SUM(AcceptedCmp1) AS Campaign_1_Accepted,
    SUM(AcceptedCmp2) AS Campaign_2_Accepted,
    SUM(AcceptedCmp3) AS Campaign_3_Accepted,
    SUM(AcceptedCmp4) AS Campaign_4_Accepted,
    SUM(AcceptedCmp5) AS Campaign_5_Accepted
FROM marketing_campaign;
### Identify the distribution of customers' responses to the last campaign
SELECT 
    Response,
    COUNT(*) AS Num_Customers,
    ROUND( (COUNT(*) / (SELECT COUNT(*) FROM marketing_campaign)) * 100, 2) AS Percentage
FROM marketing_campaign
GROUP BY Response;
### Calculate the average number of children and teenagers in customers' households
SELECT 
    ROUND(AVG(Kidhome), 2) AS Avg_Children,
    ROUND(AVG(Teenhome), 2) AS Avg_Teenagers
FROM marketing_campaign;
### Create an Age column by subtracting year_birth from the current year
SELECT 
    *,
    YEAR(CURDATE()) - Year_Birth AS Age
FROM marketing_campaign;
### CREATING AGE GROUP ###
SELECT *,
    CASE
        WHEN Age BETWEEN 18 AND 25 THEN '18-25'
        WHEN Age BETWEEN 26 AND 35 THEN '26-35'
        WHEN Age BETWEEN 36 AND 45 THEN '36-45'
        WHEN Age BETWEEN 46 AND 55 THEN '46-55'
        ELSE '56+'
    END AS Age_group
FROM marketing_campaign;
##Determine the average number of visits per month for customers in each age group
-- Step 1: Disable safe update mode
SET SQL_SAFE_UPDATES = 0;

-- Step 2: Update the Age_group column
UPDATE marketing_campaign
SET Age_group = CASE
    WHEN Age BETWEEN 18 AND 25 THEN '18-25'
    WHEN Age BETWEEN 26 AND 35 THEN '26-35'
    WHEN Age BETWEEN 36 AND 45 THEN '36-45'
    WHEN Age BETWEEN 46 AND 55 THEN '46-55'
    ELSE '56+'
END;

-- Step 3: Re-enable safe update mode
SET SQL_SAFE_UPDATES = 1;




SELECT 
    Age_group,
    ROUND(AVG(NumWebVisitsMonth), 2) AS Avg_Visits_Per_Month,
    COUNT(*) AS Num_Customers
FROM marketing_campaign
GROUP BY Age_group
ORDER BY Age_group;







