
-- =====================================================
-- RETAIL TRANSACTION DATA CLEANING
-- =====================================================


-- =====================================================
-- 1. DATASET INSPECTION
-- =====================================================

SELECT *
FROM retail_transactions;


-- =====================================================
-- 2. NULL AND EMPTY VALUE ANALYSIS
-- =====================================================

SELECT
    COUNT(*) AS total_rows,
    SUM(Transaction_ID IS NULL OR Transaction_ID = '') AS null_transaction_id,
    SUM(Customer_ID IS NULL OR Customer_ID = '') AS null_customer_id,
    SUM(Name IS NULL OR Name = '') AS null_name,
    SUM(Email IS NULL OR Email = '') AS null_email,
    SUM(Phone IS NULL) AS null_phone,
    SUM(Address IS NULL) AS null_address,
    SUM(City IS NULL OR City = '') AS null_city,
    SUM(State IS NULL OR State = '') AS null_state,
    SUM(Zipcode IS NULL) AS null_zipcode,
    SUM(Country IS NULL OR Country = '') AS null_country,
    SUM(Age IS NULL) AS null_age,
    SUM(Gender IS NULL OR Gender = '') AS null_gender,
    SUM(Income IS NULL) AS null_income,
    SUM(Customer_Segment IS NULL OR Customer_Segment = '') AS null_customer_segment,
    SUM(date IS NULL) AS null_date,
    SUM(Year IS NULL) AS null_year,
    SUM(Month IS NULL OR Month = '') AS null_month,
    SUM(Time IS NULL) AS null_time,
    SUM(Total_Purchases IS NULL) AS null_total_purchases,
    SUM(Amount IS NULL) AS null_amount,
    SUM(Total_Amount IS NULL) AS null_total_amount,
    SUM(Product_Category IS NULL OR Product_Category = '') AS null_product_category,
    SUM(Product_Brand IS NULL OR Product_Brand = '') AS null_product_brand,
    SUM(Product_Type IS NULL OR Product_Type = '') AS null_product_type,
    SUM(Feedback IS NULL OR Feedback = '') AS null_feedback,
    SUM(Shipping_Method IS NULL OR Shipping_Method = '') AS null_shipping_method,
    SUM(Payment_Method IS NULL OR Payment_Method = '') AS null_payment_method,
    SUM(Order_Status IS NULL OR Order_Status = '') AS null_order_status,
    SUM(Ratings IS NULL) AS null_ratings,
    SUM(Products IS NULL OR Products = '') AS null_products
FROM retail_transactions;


-- =====================================================
-- 3. EXACT DUPLICATE RECORD IDENTIFICATION
-- =====================================================

WITH duplicat AS (
    SELECT *,
           ROW_NUMBER() OVER (
               PARTITION BY
                   Transaction_ID, Customer_ID, Name, Email, Phone,
                   Address, City, State, Zipcode, Country, Age, Gender,
                   Income, Customer_Segment, date, Year, Month, Time,
                   Total_Purchases, Amount, Total_Amount, Product_Category,
                   Product_Brand, Product_Type, Feedback, Shipping_Method,
                   Payment_Method, Order_Status, Ratings, Products
               ORDER BY row_id
           ) AS ranks
    FROM retail_transactions
)
SELECT *
FROM duplicat
WHERE ranks > 1;


-- =====================================================
-- 4. ADD UNIQUE ROW IDENTIFIER
-- =====================================================

-- Run only if row_id does not already exist.

-- ALTER TABLE retail_transactions
-- ADD COLUMN row_id INT NOT NULL AUTO_INCREMENT PRIMARY KEY;


-- =====================================================
-- 5. EXACT DUPLICATE RECORD REMOVAL
-- =====================================================

SET SQL_SAFE_UPDATES = 0;

WITH duplicates AS (
    SELECT row_id,
           ROW_NUMBER() OVER (
               PARTITION BY
                   Transaction_ID, Customer_ID, Name, Email, Phone,
                   Address, City, State, Zipcode, Country, Age, Gender,
                   Income, Customer_Segment, date, Year, Month, Time,
                   Total_Purchases, Amount, Total_Amount, Product_Category,
                   Product_Brand, Product_Type, Feedback, Shipping_Method,
                   Payment_Method, Order_Status, Ratings, Products
               ORDER BY row_id
           ) AS ranks
    FROM retail_transactions
)
DELETE FROM retail_transactions
WHERE row_id IN (
    SELECT row_id
    FROM duplicates
    WHERE ranks > 1
);

SET SQL_SAFE_UPDATES = 1;


-- =====================================================
-- 6. NEGATIVE VALUE IDENTIFICATION
-- =====================================================

SELECT *
FROM retail_transactions
WHERE Age < 0
   OR Total_Purchases < 0
   OR Amount < 0
   OR Total_Amount < 0
   OR Ratings < 0;


-- =====================================================
-- 7. REPLACE NULL AND EMPTY TEXT VALUES WITH 'NA'
-- =====================================================

UPDATE retail_transactions
SET
    Name = COALESCE(NULLIF(Name, ''), 'NA'),
    Email = COALESCE(NULLIF(Email, ''), 'NA'),
    Phone = COALESCE(NULLIF(Phone, ''), 'NA'),
    Address = COALESCE(NULLIF(Address, ''), 'NA'),
    City = COALESCE(NULLIF(City, ''), 'NA'),
    State = COALESCE(NULLIF(State, ''), 'NA'),
    Country = COALESCE(NULLIF(Country, ''), 'NA'),
    Gender = COALESCE(NULLIF(Gender, ''), 'NA'),
    Customer_Segment = COALESCE(NULLIF(Customer_Segment, ''), 'NA'),
    Product_Category = COALESCE(NULLIF(Product_Category, ''), 'NA'),
    Product_Brand = COALESCE(NULLIF(Product_Brand, ''), 'NA'),
    Product_Type = COALESCE(NULLIF(Product_Type, ''), 'NA'),
    Feedback = COALESCE(NULLIF(Feedback, ''), 'NA'),
    Shipping_Method = COALESCE(NULLIF(Shipping_Method, ''), 'NA'),
    Payment_Method = COALESCE(NULLIF(Payment_Method, ''), 'NA'),
    Order_Status = COALESCE(NULLIF(Order_Status, ''), 'NA'),
    Products = COALESCE(NULLIF(Products, ''), 'NA');


-- =====================================================
-- 8. UPDATE MISSING MONTH VALUES USING DATE
-- =====================================================

UPDATE retail_transactions
SET Month = COALESCE(NULLIF(Month, ''), MONTHNAME(date))
WHERE Month IS NULL OR Month = '';


-- =====================================================
-- 9. CALCULATE TOTAL AMOUNT
-- =====================================================

UPDATE retail_transactions
SET Total_Amount = Total_Purchases * Amount;


-- =====================================================
-- 10. FINAL DATASET INSPECTION
-- =====================================================

SELECT *
FROM retail_transactions;
