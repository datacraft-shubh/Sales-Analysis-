
-- ==========================================
-- RETAIL TRANSACTION ANALYSIS
-- SALES ANALYSIS
-- ==========================================

-- 1. OVERALL SALES PERFORMANCE
SELECT
    SUM(Total_Amount) AS Total_revenue,
    SUM(Total_Purchases) AS Total_quantity,
    COUNT(DISTINCT Transaction_ID) AS Total_orders,
    COUNT(DISTINCT Customer_ID) AS Unique_customers,
    ROUND(SUM(Total_Amount) / NULLIF(COUNT(DISTINCT Transaction_ID), 0), 2) AS AOV,
    ROUND(AVG(Ratings), 2) AS Avg_ratings
FROM retail_transactions;


-- 2. COUNTRY-WISE REVENUE ANALYSIS
SELECT
    Country,
    SUM(Total_Amount) AS Total_revenue
FROM retail_transactions
GROUP BY Country
ORDER BY Total_revenue DESC;


-- 3. PRODUCT CATEGORY-WISE SALES ANALYSIS
SELECT
    Product_Category,
    SUM(Total_Amount) AS Total_revenue
FROM retail_transactions
GROUP BY Product_Category
ORDER BY Total_revenue DESC;


-- 4. PRODUCT TYPE-WISE SALES ANALYSIS
SELECT
    Product_Type,
    SUM(Total_Amount) AS Total_revenue
FROM retail_transactions
GROUP BY Product_Type
ORDER BY Total_revenue DESC;


-- 5. MONTHLY REVENUE ANALYSIS
SELECT
    Month,
    SUM(Total_Amount) AS Total_revenue
FROM retail_transactions
GROUP BY Month
ORDER BY Total_revenue DESC;


-- 6. CUSTOMER SEGMENT-WISE SALES ANALYSIS
SELECT
    Customer_Segment,
    SUM(Total_Amount) AS Total_revenue,
    COUNT(DISTINCT Transaction_ID) AS Total_orders,
    COUNT(DISTINCT Customer_ID) AS Unique_customers
FROM retail_transactions
GROUP BY Customer_Segment
ORDER BY Total_revenue DESC;


-- 7. PAYMENT METHOD-WISE REVENUE ANALYSIS
SELECT
    Payment_Method,
    SUM(Total_Amount) AS Total_revenue
FROM retail_transactions
GROUP BY Payment_Method
ORDER BY Total_revenue DESC;


-- 8. ORDER STATUS-WISE REVENUE ANALYSIS
SELECT
    Order_Status,
    SUM(Total_Amount) AS Total_revenue
FROM retail_transactions
GROUP BY Order_Status
ORDER BY Total_revenue DESC;


-- 9. FEEDBACK-WISE REVENUE ANALYSIS
SELECT
    Feedback,
    SUM(Total_Amount) AS Total_revenue
FROM retail_transactions
GROUP BY Feedback
ORDER BY Total_revenue DESC;


-- 10. GENDER-WISE REVENUE ANALYSIS
SELECT
    Gender,
    SUM(Total_Amount) AS Total_revenue
FROM retail_transactions
GROUP BY Gender
ORDER BY Total_revenue DESC;


-- 11. PRODUCT BRAND-WISE REVENUE ANALYSIS
SELECT
    Product_Brand,
    SUM(Total_Amount) AS Total_revenue,
    SUM(Total_Purchases) AS Total_quantity
FROM retail_transactions
GROUP BY Product_Brand
ORDER BY Total_revenue DESC;


-- 12. YEAR-WISE REVENUE ANALYSIS
SELECT
    Year,
    SUM(Total_Amount) AS Total_revenue
FROM retail_transactions
GROUP BY Year
ORDER BY Year;


-- 13. MONTHLY SALES TREND
SELECT
    YEAR(date) AS Sales_Year,
    MONTH(date) AS Sales_Month_Number,
    MONTHNAME(date) AS Sales_Month,
    SUM(Total_Amount) AS Total_revenue
FROM retail_transactions
WHERE date IS NOT NULL
GROUP BY YEAR(date), MONTH(date), MONTHNAME(date)
ORDER BY Sales_Year, Sales_Month_Number;


-- 14. AGE GROUP-WISE REVENUE ANALYSIS
SELECT
    CASE
        WHEN Age < 18 THEN 'Below 18'
        WHEN Age BETWEEN 18 AND 25 THEN '18-25'
        WHEN Age BETWEEN 26 AND 35 THEN '26-35'
        WHEN Age BETWEEN 36 AND 45 THEN '36-45'
        WHEN Age BETWEEN 46 AND 60 THEN '46-60'
        ELSE 'Above 60'
    END AS Age_Group,
    SUM(Total_Amount) AS Total_revenue,
    COUNT(DISTINCT Customer_ID) AS Unique_customers
FROM retail_transactions
WHERE Age IS NOT NULL AND Age >= 0
GROUP BY Age_Group
ORDER BY Total_revenue DESC;


-- 15. CATEGORY-WISE CUSTOMER RATINGS
SELECT
    Product_Category,
    ROUND(AVG(Ratings), 2) AS Avg_ratings,
    COUNT(Ratings) AS Total_ratings
FROM retail_transactions
WHERE Ratings IS NOT NULL
GROUP BY Product_Category
ORDER BY Avg_ratings DESC;
