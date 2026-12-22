USE myntra_ecommerce;

SHOW TABLES;

DESCRIBE myntra_products;

-- Count the records
SELECT COUNT(*) AS Total_Products
FROM myntra_products;

-- Display all products
SELECT *
FROM myntra_products;

-- Display important product information
SELECT
    `Product Id`,
    `Product Name`,
    Brand,
    `List Price`,
    `Sale Price`,
    `Discount Percentage`,
    `Average Rating`
FROM myntra_products;

-- Find unique brands
SELECT DISTINCT Brand
FROM myntra_products;

-- Find unique product categories
SELECT DISTINCT `Sub Category 1`
FROM myntra_products;

-- Find unique colors
SELECT DISTINCT Color
FROM myntra_products;

-- Count products by gender
SELECT
    Gender,
    COUNT(*) AS Total_Products
FROM myntra_products
GROUP BY Gender;

-- Count products for each brand
SELECT
    Brand,
    COUNT(*) AS Total_Products
FROM myntra_products
GROUP BY Brand
ORDER BY Total_Products DESC;

-- Find the most expensive products
SELECT
    `Product Name`,
    Brand,
    `Sale Price`
FROM myntra_products
ORDER BY `Sale Price` DESC
LIMIT 5;

-- Find the cheapest products
SELECT
    `Product Name`,
    Brand,
    `Sale Price`
FROM myntra_products
ORDER BY `Sale Price` ASC
LIMIT 5;

-- Calculate average sale price by brand
SELECT
    Brand,
    ROUND(AVG(`Sale Price`), 2) AS Average_Sale_Price
FROM myntra_products
GROUP BY Brand
ORDER BY Average_Sale_Price DESC;

-- Find brands with more than one product
SELECT
    Brand,
    COUNT(*) AS Product_Count
FROM myntra_products
GROUP BY Brand
HAVING COUNT(*) > 1;

-- Find products by a particular brand
SELECT
    `Product Name`,
    Brand,
    `Sale Price`
FROM myntra_products
WHERE Brand = 'Roadster';

-- Calculate total list price
SELECT
    SUM(`List Price`) AS Total_List_Price
FROM myntra_products;

-- Calculate average selling price
SELECT
    ROUND(AVG(`Sale Price`), 2) AS Average_Sale_Price
FROM myntra_products;

-- Calculate maximum and minimum selling prices
SELECT
    MAX(`Sale Price`) AS Maximum_Price,
    MIN(`Sale Price`) AS Minimum_Price
FROM myntra_products;

-- Calculate actual customer savings
SELECT
    `Product Name`,
    `List Price`,
    `Sale Price`,
    (`List Price` - `Sale Price`) AS Customer_Savings
FROM myntra_products
ORDER BY Customer_Savings DESC;

-- Calculate the actual discount percentage
SELECT
    `Product Name`,
    ROUND(
        (`List Price` - `Sale Price`)
        / NULLIF(`List Price`, 0) * 100,
        2
    ) AS Calculated_Discount
FROM myntra_products;

-- Find products with discounts above 20%
SELECT
    `Product Name`,
    Brand,
    `Discount Percentage`
FROM myntra_products
WHERE `Discount Percentage` > 20;

-- Classify products according to price
SELECT
    `Product Name`,
    `Sale Price`,
    CASE
        WHEN `Sale Price` < 500
            THEN 'Budget Products'
        WHEN `Sale Price` BETWEEN 500 AND 1500
            THEN 'Medium Price Products'
        ELSE 'Premium Products'
    END AS Price_Category
FROM myntra_products;

-- Find products with a sale price below the average
SELECT
    `Product Name`,
    `Sale Price`
FROM myntra_products
WHERE `Sale Price` <
    (SELECT AVG(`Sale Price`)
     FROM myntra_products);
     
-- Find the highest-rated products
SELECT
    `Product Name`,
    Brand,
    `Average Rating`
FROM myntra_products
WHERE `Average Rating` IS NOT NULL
ORDER BY `Average Rating` DESC;

-- Calculate average product rating
SELECT
    ROUND(AVG(`Average Rating`), 2)
    AS Overall_Average_Rating
FROM myntra_products;

-- Find products having ratings above 4
SELECT
    `Product Name`,
    `Average Rating`
FROM myntra_products
WHERE `Average Rating` > 4;

-- Find products with the highest number of customer ratings
SELECT
    `Product Name`,
    Brand,
    `Total Number Of Ratings`
FROM myntra_products
ORDER BY `Total Number Of Ratings` DESC
LIMIT 5;

-- Classify products according to customer ratings
SELECT
    `Product Name`,
    `Average Rating`,
    CASE
        WHEN `Average Rating` >= 4
            THEN 'Excellent'
        WHEN `Average Rating` >= 3
            THEN 'Good'
        WHEN `Average Rating` >= 2
            THEN 'Average'
        ELSE 'Poor'
    END AS Rating_Category
FROM myntra_products
WHERE `Average Rating` IS NOT NULL;

-- Calculate five-star rating percentage
SELECT
    `Product Name`,
    ROUND(
        `Star5 Count` * 100.0 /
        NULLIF(
            `Star1 Count` +
            `Star2 Count` +
            `Star3 Count` +
            `Star4 Count` +
            `Star5 Count`,
            0
        ),
        2
    ) AS Five_Star_Percentage
FROM myntra_products;

-- Compare all five star-rating counts
SELECT
    SUM(`Star1 Count`) AS One_Star,
    SUM(`Star2 Count`) AS Two_Star,
    SUM(`Star3 Count`) AS Three_Star,
    SUM(`Star4 Count`) AS Four_Star,
    SUM(`Star5 Count`) AS Five_Star
FROM myntra_products;

-- Count products by subcategory
SELECT
    `Sub Category 1`,
    COUNT(*) AS Total_Products
FROM myntra_products
GROUP BY `Sub Category 1`
ORDER BY Total_Products DESC;

-- Analyze products by color
SELECT
    Color,
    COUNT(*) AS Total_Products
FROM myntra_products
GROUP BY Color
ORDER BY Total_Products DESC;

-- Analyze product availability
SELECT
    Availability,
    COUNT(*) AS Total_Products
FROM myntra_products
GROUP BY Availability;

-- Find available products
SELECT
    `Product Name`,
    Brand,
    Availability
FROM myntra_products
WHERE LOWER(Availability) LIKE '%available%';

-- Analyze products by gender and brand
SELECT
    Gender,
    Brand,
    COUNT(*) AS Product_Count
FROM myntra_products
GROUP BY Gender, Brand
ORDER BY Gender, Product_Count DESC;

-- Find missing values in important columns
SELECT
    COUNT(*) - COUNT(Brand) AS Missing_Brand,
    COUNT(*) - COUNT(`Product Name`) AS Missing_Name,
    COUNT(*) - COUNT(`Sale Price`) AS Missing_Sale_Price,
    COUNT(*) - COUNT(`Average Rating`) AS Missing_Rating,
    COUNT(*) - COUNT(Gender) AS Missing_Gender
FROM myntra_products;

-- Find duplicate product IDs
SELECT
    `Product Id`,
    COUNT(*) AS Duplicate_Count
FROM myntra_products
GROUP BY `Product Id`
HAVING COUNT(*) > 1;

-- Find duplicate unique IDs
SELECT
    `Uniq Id`,
    COUNT(*) AS Duplicate_Count
FROM myntra_products
GROUP BY `Uniq Id`
HAVING COUNT(*) > 1;

-- Find products with inconsistent pricing
SELECT *
FROM myntra_products
WHERE `Sale Price` < 0
   OR `List Price` < 0
   OR `Sale Price` > `List Price`;
   
   -- Display products with missing ratings
   SELECT
    `Product Name`,
    Brand,
    `Average Rating`
FROM myntra_products
WHERE `Average Rating` IS NULL;

-- Display missing ratings as Not Rated
SELECT
    `Product Name`,
    COALESCE(
        CAST(`Average Rating` AS CHAR),
        'Not Rated'
    ) AS Product_Rating
FROM myntra_products;

-- Find products above the average selling price
SELECT
    `Product Name`,
    Brand,
    `Sale Price`
FROM myntra_products
WHERE `Sale Price` >
    (SELECT AVG(`Sale Price`)
     FROM myntra_products);
     
     -- Find products with the maximum discount
     SELECT
    `Product Name`,
    Brand,
    `Discount Percentage`
FROM myntra_products
WHERE `Discount Percentage` =
    (SELECT MAX(`Discount Percentage`)
     FROM myntra_products);
     
     -- Rank products according to sale price
     SELECT
    `Product Name`,
    `Sale Price`,
    RANK() OVER (
        ORDER BY `Sale Price` DESC
    ) AS Price_Rank
FROM myntra_products;

-- Rank brands according to average product rating
SELECT
    Brand,
    ROUND(AVG(`Average Rating`), 2) AS Average_Rating,
    DENSE_RANK() OVER (
        ORDER BY AVG(`Average Rating`) DESC
    ) AS Brand_Rank
FROM myntra_products
GROUP BY Brand;

-- Use a CTE to identify premium products
WITH Premium_Products AS
(
    SELECT
        `Product Name`,
        Brand,
        `Sale Price`
    FROM myntra_products
    WHERE `Sale Price` > 1500
)
SELECT *
FROM Premium_Products;

-- Calculate cumulative product prices
SELECT
    `Product Name`,
    `Sale Price`,
    SUM(`Sale Price`) OVER (
        ORDER BY `Sale Price`
    ) AS Cumulative_Price
FROM myntra_products;

-- Create a product information view
CREATE OR REPLACE VIEW product_information AS
SELECT
    `Product Id`,
    `Product Name`,
    Brand,
    Gender,
    Color,
    `List Price`,
    `Sale Price`,
    `Average Rating`
FROM myntra_products;

SELECT * FROM product_information;

-- Create a discounted products view
CREATE OR REPLACE VIEW discounted_products AS
SELECT
    `Product Name`,
    Brand,
    `List Price`,
    `Sale Price`,
    `Discount Percentage`
FROM myntra_products
WHERE `Discount Percentage` > 0;

SELECT * FROM discounted_products;

-- Create a highly rated products view
CREATE OR REPLACE VIEW highly_rated_products AS
SELECT
    `Product Name`,
    Brand,
    `Average Rating`
FROM myntra_products
WHERE `Average Rating` >= 4;

SELECT * FROM highly_rated_products;

-- Create a procedure to search products by price range
DELIMITER //

CREATE PROCEDURE GetProductsByPrice(
    IN min_price DECIMAL(10,2),
    IN max_price DECIMAL(10,2)
)
BEGIN
    SELECT
        `Product Name`,
        Brand,
        `Sale Price`
    FROM myntra_products
    WHERE `Sale Price`
    BETWEEN min_price AND max_price;
END //

DELIMITER ;

CALL GetProductsByPrice(500, 2000);

-- Create a procedure to search by brand
DELIMITER //

CREATE PROCEDURE GetProductsByBrand(
    IN input_brand VARCHAR(255)
)
BEGIN
    SELECT *
    FROM myntra_products
    WHERE Brand = input_brand;
END //

DELIMITER ;

CALL GetProductsByBrand('Roadster');

-- Overall Myntra product summary
SELECT
    COUNT(*) AS Total_Products,
    COUNT(DISTINCT Brand) AS Total_Brands,
    COUNT(DISTINCT Gender) AS Gender_Categories,
    ROUND(AVG(`Sale Price`), 2) AS Average_Sale_Price,
    MAX(`Sale Price`) AS Highest_Sale_Price,
    MIN(`Sale Price`) AS Lowest_Sale_Price,
    ROUND(AVG(`Discount Percentage`), 2)
        AS Average_Discount,
    ROUND(AVG(`Average Rating`), 2)
        AS Average_Rating
FROM myntra_products;

-- Identify products offering the highest customer savings
SELECT
    `Product Name`,
    Brand,
    `List Price`,
    `Sale Price`,
    (`List Price` - `Sale Price`) AS Savings
FROM myntra_products
ORDER BY Savings DESC
LIMIT 5;

-- Identify products with high ratings and high discounts
SELECT
    `Product Name`,
    Brand,
    `Average Rating`,
    `Discount Percentage`
FROM myntra_products
WHERE `Average Rating` >= 4
AND `Discount Percentage` >= 20;

-- Find products that have high customer interest
SELECT
    `Product Name`,
    Brand,
    `Total Number Of Ratings`,
    `Average Rating`
FROM myntra_products
WHERE `Total Number Of Ratings` > 0
ORDER BY `Total Number Of Ratings` DESC;

-- Calculate brand-wise total customer ratings
SELECT
    Brand,
    SUM(`Total Number Of Ratings`)
        AS Total_Customer_Ratings,
    ROUND(AVG(`Average Rating`), 2)
        AS Average_Rating
FROM myntra_products
GROUP BY Brand
ORDER BY Total_Customer_Ratings DESC;

-- Find the best-rated brand
SELECT
    Brand,
    ROUND(AVG(`Average Rating`), 2)
        AS Average_Rating
FROM myntra_products
WHERE `Average Rating` IS NOT NULL
GROUP BY Brand
ORDER BY Average_Rating DESC
LIMIT 1;

-- Find products with the highest discount-to-price relationship
SELECT
    `Product Name`,
    `Sale Price`,
    `Discount Percentage`,
    ROUND(
        `Discount Percentage` /
        NULLIF(`Sale Price`, 0),
        4
    ) AS Discount_Price_Ratio
FROM myntra_products
WHERE `Sale Price` > 0
ORDER BY Discount_Price_Ratio DESC;

