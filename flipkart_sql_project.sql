-- =====================================================
-- Flipkart SQL Project
-- ======================================================  
-- 1. Create Database 
CREATE DATABASE flipkart_db;
-- 2. Use Database
USE flipkart_db;
-- 3. Create Table
CREATE TABLE flipkart_products(
product_id VARCHAR(30) PRIMARY KEY,
product_name VARCHAR(60),
category VARCHAR(60),
brand VARCHAR(50),
seller VARCHAR(50),
seller_city VARCHAR(60),
price DECIMAL(10,2),
discount_percent INT,
final_price DECIMAL(10,2),
rating DECIMAL(2,1)
);
-- 4. Verify Data
SELECT * FROM flipkart_products;

SELECT COUNT(*) AS total_records FROM flipkart_products;

DESCRIBE flipkart_products;

-- =============================================
-- 5. Data Cleaning
-- ============================================
-- 5.1 Check NULL values
SELECT * 
FROM  flipkart_products
WHERE product_id IS NULL
OR  product_name IS NULL
OR  category IS NULL
OR  brand IS NULL
OR  seller IS NULL
OR  seller_city IS NULL
OR  price IS NULL
OR  discount_percent IS NULL
OR  final_price IS NULL
OR  rating IS NULL;

-- 5.2 Count NULL values
SELECT
SUM(product_id IS NULL) AS product_id_null,
SUM(product_name IS NULL) AS product_name_null,
SUM(category IS NULL) AS category_null,
SUM(brand IS NULL) AS brand_null,
SUM(seller IS NULL) AS seller_null,
SUM(seller_city IS NULL) AS seller_city_null,
SUM(price IS NULL) AS price_null,
SUM(discount_percent IS NULL) AS discount_percent_null,
SUM(final_price IS NULL) AS final_price_null,
SUM(rating IS NULL) AS rating_null
FROM flipkart_products;

-- 5.3 Check Duplicate Product IDs
SELECT
product_id,
COUNT(*) AS duplicate_count
FROM flipkart_products
GROUP BY product_id
HAVING COUNT(*) > 1;  

-- 5.4 Check Duplicate Product Names
SELECT
product_name,
COUNT(*) AS duplicate_count
FROM flipkart_products
GROUP BY product_name
HAVING COUNT(*) > 1; 

-- 5.5 Check Negative Prices
SELECT * FROM flipkart_products
WHERE price < 0;

-- 5.6 Check Negative Final Prices
SELECT * FROM flipkart_products
WHERE final_price < 0;

-- 5.7 Check Invalid Discount Percent
SELECT * FROM flipkart_products
WHERE discount_percent < 0
OR discount_percent > 100;

-- 5.8 Check Invalid Ratings
SELECT * FROM flipkart_products
WHERE rating < 0
OR rating > 5;

-- ========================================
-- 6. Data Exploration
-- ========================================
-- 6.1 Total Number of Products
SELECT COUNT(*) AS total_products
FROM flipkart_products;

-- 6.2 Total Number of Categories
SELECT COUNT(DISTINCT category) AS total_categories
FROM flipkart_products;

-- 6.3 Total Number of Brands
SELECT COUNT(DISTINCT brand) AS total_brands
FROM flipkart_products;

-- 6.4 Total Number of Sellers
SELECT COUNT(DISTINCT seller) AS total_sellers
FROM flipkart_products;

-- 6.5 Total Number of Seller Cities
SELECT COUNT(DISTINCT seller_city) AS total_seller_cities
FROM flipkart_products;

-- 6.6 Average Product Price
SELECT ROUND(AVG(price), 2) AS average_price
FROM flipkart_products;

-- 6.7 Highest and Lowest Product Price
SELECT
    MAX(price) AS highest_price,
    MIN(price) AS lowest_price
FROM flipkart_products;

-- 6.8 Average Product Rating
SELECT ROUND(AVG(rating), 2) AS average_rating
FROM flipkart_products;

-- =======================================
-- 7 . Business Analysis
-- ========================================
-- 7.1 Which Category has the most products?
SELECT
category,
COUNT(*) AS total_products
FROM flipkart_products
GROUP BY category
ORDER BY total_products DESC;

-- 7.2 Which Brand has the most products?
SELECT
brand,
COUNT(*) AS total_products
FROM flipkart_products
GROUP BY brand
ORDER BY total_products DESC;

-- 7.3 Which seller has listed the most products?
SELECT
seller,
COUNT(*) AS total_products
FROM flipkart_products
GROUP BY seller
ORDER BY total_products DESC;

-- 7.4 Which seller city has the most product listings?
SELECT
seller_city,
COUNT(*) AS total_products
FROM flipkart_products
GROUP BY seller_city
ORDER BY total_products DESC;

-- 7.5 Which category has the highest average product price?
SELECT
category,
ROUND(AVG(price),2) AS average_price
FROM flipkart_products
GROUP BY category
ORDER BY average_price DESC;

-- 7.6 Which brand has the highest average rating?
SELECT
brand,
ROUND(AVG(rating),2) AS average_rating
FROM flipkart_products
GROUP BY brand
ORDER BY average_rating DESC;

-- 7.7 Which seller offers the highest average discount?
SELECT
seller,
ROUND(AVG(discount_percent),2) AS average_discount
FROM flipkart_products
GROUP BY seller
ORDER BY average_discount DESC;

-- 7.8 Top 10 most expensive products
SELECT
product_name,
category,
brand,
price
FROM flipkart_products
ORDER BY price DESC
LIMIT 10;

-- 7.9 Top 10 cheapest products
SELECT
product_name,
category,
brand,
price
FROM flipkart_products
ORDER BY PRICE 
LIMIT 10;

-- 7.10 Which products are priced above the average product price?
SELECT
product_name,
category,
brand,
price
FROM flipkart_products
WHERE price >
(
SELECT AVG(price)
FROM flipkart_products
)
ORDER BY price DESC;

-- ============================
-- 8. CASE Statements
-- ============================
-- 8.1 Categorize Products by Price
 SELECT
   product_name,
   price,
   CASE
       WHEN price < 10000 THEN 'Budget'
       WHEN price BETWEEN 10000 AND 30000 THEN 'Mid-range'
       ELSE 'Premium'
   END AS price_category 
FROM flipkart_products; 

-- 8.2 Categorize Products by Rating
  SELECT
    product_name,
    rating,
    CASE
        WHEN rating >= 4.5 THEN 'Excellent'
        WHEN rating >= 4.0 THEN 'Good'
        ELSE 'Average'
    END AS rating_category
FROM flipkart_products;

-- 8.3 Categorize Products by Discount
SELECT
    product_name,
    discount_percent,
    CASE
        WHEN discount_percent >= 50 THEN 'High Discount'
        WHEN discount_percent >= 20 THEN 'Medium Discount'
        ELSE 'Low Discount'
    END AS discount_category
FROM flipkart_products;

-- ===============================
-- 9. Subqueries
-- ===============================
-- 9.1 Products with Maximum Price
SELECT
product_name,
category,
brand,
price
FROM flipkart_products
WHERE price =
(
SELECT MAX(price)
FROM flipkart_products
);

-- 9.2 Products with Minimum Rating
SELECT
product_name,
category,
brand,
rating
FROM flipkart_products
WHERE rating=
(
SELECT MIN(rating)
FROM flipkart_products
);

-- ====================================
-- 10. Common Table Expressions (CTEs)
-- ====================================

-- 10.1 Average Price of Products
WITH average_price AS
(
   SELECT 
       ROUND(AVG(price),2) AS avg_price
   FROM flipkart_products
)

SELECT * FROM average_price;

-- 10.2 Products Above Average Rating
WITH average_rating AS 
(
    SELECT 
        ROUND(AVG(rating),2) AS avg_rating
	FROM flipkart_products
)

SELECT
p.product_name,
p.category,
p.brand,
p.rating
FROM flipkart_products AS p
CROSS JOIN average_rating AS ar
WHERE p.rating > ar.avg_rating
ORDER BY p.rating DESC;

-- 10.3 Brand-wise Average Discount
WITH brand_discount AS
(
  SELECT
    brand,
	ROUND(AVG(discount_percent),2) AS average_discount
  FROM flipkart_products
  GROUP BY brand
)

SELECT * FROM brand_discount
ORDER BY average_discount DESC;

-- 10.4 Category-wise Total Sales
WITH category_sales AS 
(
   SELECT
      category,
	  ROUND(SUM(final_price),2) AS total_sales
   FROM flipkart_products
   GROUP BY category
)

SELECT * FROM category_sales
ORDER BY total_sales DESC;

-- 10.5 Seller-wise Average Product Price
WITH seller_price AS 
(
    SELECT
        seller,
		ROUND(AVG(price),2) AS average_price
    FROM flipkart_products
    GROUP BY seller
)

SELECT * FROM seller_price
ORDER BY average_price DESC;

-- ================================
-- 11. Window Functions
-- ===============================
-- 11.1 Top 3 Most Expensive Products in Each Category
WITH ranked_products AS
(
	SELECT
        product_name,
        category,
        price,
        ROW_NUMBER() OVER(
            PARTITION BY category 
            ORDER BY price DESC
        ) AS rn
    FROM flipkart_products
)

SELECT * FROM ranked_products
WHERE rn <= 3;

-- 11.2 Rank Products by Price Within Each Category
SELECT
    product_name,
	category,
	price,
	RANK() OVER(
        PARTITION BY category
        ORDER BY price DESC
    ) AS price_rank
 FROM flipkart_products;   
 
-- 11.3 Highest Rated Product in Each Category
WITH rated_products AS
(
   SELECT
       product_name,
       category,
       rating,
       DENSE_RANK() OVER(
			PARTITION BY category
			ORDER BY rating DESC
       ) AS rating_rank   
   FROM flipkart_products
)
    
 SELECT * FROM rated_products
 WHERE rating_rank = 1;

-- 11.4 Compare Product Price With Previous Product
SELECT
    product_name,
    category,
    price,
    LAG(price) OVER(
        PARTITION BY category
        ORDER BY price
    ) AS previous_price
FROM flipkart_products;

-- 11.5 Compare Product Price With Next Product
SELECT
    product_name,
    category,
    price,
    LEAD(price) OVER(
        PARTITION BY category
        ORDER BY price
    ) AS next_price
FROM flipkart_products;

-- ====================================
-- 12. Project Conclusion
-- ====================================

-- Project Summary
-- Successfully analyzed the Flipkart product dataset using SQL.
-- Performed data cleaning, data exploration, business analysis,
-- and advanced SQL querying to extract meaningful business insights.

-- Key Insights
-- 1. Toys has the highest number of products (9,751).
-- 2. Prestige has the highest number of products among brands (5,208).
-- 3. ValueKart has the highest number of product listings (9,726).
-- 4. Pune has the highest number of seller listings (9,747).
-- 5. Beauty has the highest average product price (30,342.07).
-- 6. Sony has the highest average product rating (3.02).
-- 7. SmartDeals offers the highest average discount (21.51%).
-- 8. Identified the Top 10 most expensive and Top 10 cheapest products.

-- Conclusion
-- This project demonstrates the practical application of SQL for
-- data cleaning, data exploration, business analysis, and advanced
-- SQL querying using CASE Statements, Subqueries, Common Table
-- Expressions (CTEs), and Window Functions. The analysis provides
-- meaningful insights into product categories, brands, sellers,
-- pricing, discounts, and ratings, supporting data-driven
-- business decision-making.

   
   
   
   
   
   