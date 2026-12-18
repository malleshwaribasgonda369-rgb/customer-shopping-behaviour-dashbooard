create database customer_behaviour;
use customer_behaviour;
show databases;
show tables;
select version();
show variables like 'port';
select * from customer;

select Gender,sum('Purchase_Amount_(USD)') as revenue
from customer
group by Gender;
SELECT
    Customer_ID,
    `Purchase_Amount_(USD)`
FROM customer
WHERE Discount_Applied = 'Yes'
AND `Purchase_Amount_(USD)` >=
(
    SELECT AVG(`Purchase_Amount_(USD)`)
    FROM customer
);
select item_purchased,round(avg('review_rating::numeric'),2)as 'Average_product_rating'
from customer
group by item_purchased
order by avg('review_rating') desc
limit 5;


SELECT ROUND(AVG(Review_Rating), 2)
FROM customer;
SELECT
    Item_Purchased,
    ROUND(AVG(Review_Rating), 2) AS Average_Product_Rating
FROM customer
GROUP BY Item_Purchased
ORDER BY Average_Product_Rating DESC
LIMIT 5;

SELECT
    Shipping_Type,
    ROUND(AVG(`Purchase_Amount_(USD)`), 2) AS Average_Purchase_Amount
FROM customer
GROUP BY Shipping_Type;

SELECT
    Subscription_Status,
    COUNT(Customer_ID) AS Total_Customers,
    ROUND(AVG(`Purchase_Amount_(USD)`), 2) AS Average_Spending
FROM customer
GROUP BY Subscription_Status
ORDER BY Average_Spending DESC;

SELECT
    Location,
    COUNT(Customer_ID) AS Total_Customers
FROM customer
GROUP BY Location
ORDER BY Total_Customers DESC
LIMIT 5;

SELECT
    Item_Purchased,
    COUNT(*) AS Total_Purchases,
    SUM(CASE
        WHEN Discount_Applied = 'Yes' THEN 1
        ELSE 0
    END) AS Discounted_Purchases,
    ROUND(
        SUM(CASE
            WHEN Discount_Applied = 'Yes' THEN 1
            ELSE 0
        END) * 100.0 / COUNT(*), 2
    ) AS Discount_Percentage
FROM customer
GROUP BY Item_Purchased
ORDER BY Discount_Percentage DESC
LIMIT 5;
SELECT
    Item_Purchased,
    COUNT(*) AS Total_Purchases,
    SUM(CASE
        WHEN Discount_Applied = 'Yes' THEN 1
        ELSE 0
    END) AS Discounted_Purchases,
    ROUND(
        SUM(CASE
            WHEN Discount_Applied = 'Yes' THEN 1
            ELSE 0
        END) * 100.0 / COUNT(*), 2
    ) AS Discount_Rate
FROM customer
GROUP BY Item_Purchased
ORDER BY Discount_Rate DESC
LIMIT 5;

-- Q6. Which 5 products have the highest percentage of purchases with discounts applied?
SELECT 
    item_purchased,
    ROUND(100 * SUM(CASE WHEN discount_applied = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 2) AS discount_rate
FROM customer
GROUP BY item_purchased
ORDER BY discount_rate DESC
LIMIT 5;

-- Q6. Which 5 products have the highest percentage of purchases with discounts applied?
SELECT 
    item_purchased,
    ROUND(100 * SUM(CASE WHEN discount_applied = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 2) AS discount_rate
FROM customer
GROUP BY item_purchased
ORDER BY discount_rate DESC
LIMIT 5;
WITH customer_type AS (
    SELECT 
        customer_id,
        previous_purchases,
        CASE 
            WHEN previous_purchases = 1 THEN 'New'
            WHEN previous_purchases BETWEEN 2 AND 10 THEN 'Returning'
            ELSE 'Loyal'
        END AS customer_segment
    FROM customer
)
SELECT 
    customer_segment,
    COUNT(*) AS "Number of Customers"
FROM customer_type
GROUP BY customer_segment
ORDER BY "Number of Customers" DESC;

WITH item_counts AS (
    SELECT 
        category,
        item_purchased,
        COUNT(customer_id) AS total_orders,
        ROW_NUMBER() OVER (
            PARTITION BY category 
            ORDER BY COUNT(customer_id) DESC
        ) AS item_rank
    FROM customer
    GROUP BY category, item_purchased
)
SELECT 
    item_rank,
    category,
    item_purchased,
    total_orders
FROM item_counts
WHERE item_rank <= 3;

select subscription_status,
count(customer_id) as repeat_buyer
from customer 
where previous_purchases>5
group by subscription_status



select age_group,
sum(purchase_amount)

SELECT
    Item_Purchased,
    Discount_Applied,
    COUNT(*) AS Total
FROM customer
GROUP BY Item_Purchased, Discount_Applied
ORDER BY Item_Purchased;




SELECT
    Item_Purchased,
    COUNT(*) AS Total_Purchases,
    SUM(CASE
        WHEN Discount_Applied = 'Yes' THEN 1
        ELSE 0
    END) AS Discounted_Purchases,
    ROUND(
        SUM(CASE
            WHEN Discount_Applied = 'Yes' THEN 1
            ELSE 0
        END) * 100.0 / COUNT(*), 2
    ) AS Discount_Percentage
FROM customer
GROUP BY Item_Purchased
ORDER BY Discount_Percentage DESC
LIMIT 5;
SELECT
    Item_Purchased,
    Discount_Applied,
    COUNT(*) AS Total
FROM customer
WHERE Item_Purchased IN
('Hat', 'Sneakers', 'Coat', 'Sweater', 'Pants')
GROUP BY Item_Purchased, Discount_Applied
ORDER BY Item_Purchased;




SELECT
    CASE
        WHEN Age BETWEEN 18 AND 25 THEN '18-25'
        WHEN Age BETWEEN 26 AND 35 THEN '26-35'
        WHEN Age BETWEEN 36 AND 45 THEN '36-45'
        WHEN Age BETWEEN 46 AND 55 THEN '46-55'
        ELSE '56+'
    END AS Age_Group,

    SUM(`Purchase_Amount_(USD)`) AS Total_Revenue,

    ROUND(
        SUM(`Purchase_Amount_(USD)`) * 100.0 /
        (SELECT SUM(`Purchase_Amount_(USD)`)
         FROM customer),
        2
    ) AS Revenue_Contribution_Percentage

FROM customer

GROUP BY
    CASE
        WHEN Age BETWEEN 18 AND 25 THEN '18-25'
        WHEN Age BETWEEN 26 AND 35 THEN '26-35'
        WHEN Age BETWEEN 36 AND 45 THEN '36-45'
        WHEN Age BETWEEN 46 AND 55 THEN '46-55'
        ELSE '56+'
    END

ORDER BY Total_Revenue DESC;

select age_group,sum('purchase_amount_(usd)') as total_revenue
from customer
group by age_group
order by total_revenue desc;
