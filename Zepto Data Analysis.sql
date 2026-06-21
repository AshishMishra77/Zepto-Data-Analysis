DROP TABLE IF EXISTS zepto;

CREATE TABLE zepto (
    category VARCHAR(120),
    name VARCHAR(150) NOT NULL,
    mrp NUMERIC(8,2),
    discountPercent NUMERIC(5,2),
    availableQuantity INT,
    discountedSellingPrice NUMERIC(8,2),
    weightInGrams INT,
    outOfStock VARCHAR(10),
    quantity INT
);



-- Data Exploration

-- Count of rows

SELECT COUNT(*) FROM zepto;

-- Sample Data

SELECT * from zepto
limit 10;

 -- Null Values
 
SELECT *
FROM zepto
WHERE category IS NULL
   OR name IS NULL
   OR mrp IS NULL
   OR discountPercent IS NULL
   OR availableQuantity IS NULL
   OR discountedSellingPrice IS NULL
   OR weightInGrams IS NULL
   OR outOfStock IS NULL
   OR quantity IS NULL;
   
-- Different Product Categories

SELECT DISTINCT
    category
FROM
    zepto
ORDER BY category;

-- Product InStock and outOfStock

SELECT outOfStock,
       COUNT(name) AS total_products
FROM zepto
GROUP BY outOfStock;

-- Product name which are pesent more than once 

SELECT name, count(name)
from zepto
group by name
having count(name) >1 
order by count(name) desc;

-- Data Cleaning
-- Product with price 0

Select * from zepto
where mrp =0 OR discountedSellingPrice = 0; 

Delete From zepto
where mrp =0;

-- Convert Paise to Rupee MRP

UPDATE zepto
SET mrp = mrp/100.0, discountedSellingPrice = discountedSellingPrice/100.0;


-- Top 10 best-value products by discount percentage.

SELECT name, mrp, discountPercent
FROM zepto
ORDER BY discountPercent DESC
LIMIT 10;


-- High-MRP products that are out of stock.

SELECT DISTINCT name, mrp
FROM zepto
WHERE outOfStock = 'TRUE'
  AND mrp > 300
ORDER BY mrp DESC;

-- Estimated revenue by category.

SELECT category,
SUM(discountedSellingPrice * availableQuantity) AS total_revenue
FROM zepto
GROUP BY category
ORDER BY total_revenue;

-- Products with MRP > ₹500 and discount < 10%.

SELECT DISTINCT name, mrp, discountPercent
FROM zepto
WHERE mrp>500 AND discountPercent < 10
ORDER BY mrp DESC, discountPercent DESC;

-- Top 5 categories by average discount percentage.

SELECT DISTINCT category, ROUND(AVG(discountPercent),2) AS avg_discount
FROM zepto
GROUP BY category
ORDER BY avg_discount DESC
LIMIT 5;

-- Price-per-gram analysis for products above 100g.

SELECT DISTINCT
       name,
       weightInGrams,
       discountedSellingPrice,
       ROUND(discountedSellingPrice / weightInGrams, 2) AS price_per_gram
FROM zepto
WHERE weightInGrams >= 100
ORDER BY price_per_gram;

-- Product segmentation into Low / Medium / Bulk.

SELECT DISTINCT name, weightInGrams,
CASE WHEN weightInGrams < 1000 THEN 'Low'
When weightInGrams < 5000 THEN 'Medium'
ELSE 'Bulk'
END AS weight_category 
FROM zepto;

-- Total inventory weight by category.

SELECT category,
       SUM(weightInGrams * availableQuantity) AS total_weight
FROM zepto
GROUP BY category
ORDER BY total_weight DESC;

