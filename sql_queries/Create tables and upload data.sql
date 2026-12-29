CREATE DATABASE shub;
USE shub;

-- ---------------  created warrenty tables --------------------------------

CREATE TABLE retail_transactions (
    Transaction_ID VARCHAR(100),
    Customer_ID VARCHAR(100),
    Name VARCHAR(150),
    Email VARCHAR(150),
    Phone VARCHAR(30),
    Address VARCHAR(255),
    City VARCHAR(100),
    State VARCHAR(100),
    Zipcode INT,
    Country VARCHAR(100),
    Age INT,
    Gender VARCHAR(30),
    Income VARCHAR(100),
    Customer_Segment VARCHAR(100),
    date DATE,
    Year INT,
    Month VARCHAR(20),
    Time TIME,
    Total_Purchases INT,
    Amount DECIMAL(15,2),
    Total_Amount DECIMAL(15,2),
    Product_Category VARCHAR(100),
    Product_Brand VARCHAR(100),
    Product_Type VARCHAR(100),
    Feedback TEXT,
    Shipping_Method VARCHAR(100),
    Payment_Method VARCHAR(100),
    Order_Status VARCHAR(100),
    Ratings DECIMAL(3,2),
    Products TEXT
    
);

-- ------------- Load warrenty Data ------------------------------------------------------------------
LOAD DATA INFILE
'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/new_retail_data3.csv'
INTO TABLE retail_transactions
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS
(
    Transaction_ID,
    Customer_ID,
    Name,
    Email,
    Phone,
    Address,
    City,
    State,
    @Zipcode,
    Country,
    @Age,
    Gender,
    Income,
    Customer_Segment,
    @Date,
    @Year,
    Month,
    @Time,
    @Total_Purchases,
    @Amount,
    @Total_Amount,
    Product_Category,
    Product_Brand,
    Product_Type,
    Feedback,
    Shipping_Method,
    Payment_Method,
    Order_Status,
    @Ratings,
    Products
)
SET
    Zipcode = CASE
        WHEN TRIM(@Zipcode) = '' THEN NULL
        ELSE CAST(TRIM(@Zipcode) AS UNSIGNED)
    END,
    Age = NULLIF(TRIM(@Age), ''),
    `date` = CASE
        WHEN TRIM(@Date) = '' OR TRIM(@Date) = '#VALUE!' THEN NULL
        ELSE STR_TO_DATE(TRIM(@Date), '%d-%m-%Y')
    END,
    `Year` = NULLIF(TRIM(@Year), ''),
    `Time` = NULLIF(TRIM(@Time), ''),
    Total_Purchases = NULLIF(TRIM(@Total_Purchases), ''),
    Amount = NULLIF(TRIM(@Amount), ''),
    Total_Amount = NULLIF(TRIM(@Total_Amount), ''),
    Ratings = NULLIF(TRIM(@Ratings), '');
    
    
    
-- ------------------------------------------
SELECT COUNT(*) AS total_transaction
FROM retail_transactions;