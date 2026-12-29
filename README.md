# Retail Sales Analysis
### An end-to-end analysis of revenue, product performance, customers, payment methods and monthly sales

**Tools:** MySQL · SQL · Power BI
**Dataset:** Retail transactions 
**Project Type:** End-to-End Sales Data Analytics

## Dataset

📂 **Download:** [Retail Transactional Dataset (Kaggle)](https://www.kaggle.com/datasets/bhavikjikadara/retail-transactional-dataset)

## The Business Problem
A retail business sells many products across several countries and payment channels. Total revenue alone does not show what drives performance.
This project investigates:

 -  What are the key KPIs: revenue, orders, customers, Average Order Value and rating?
 - Which countries, product categories and product types contribute the most revenue?
 - Which payment methods do sales come through?
 - How does revenue vary by month?
 - How do customer ratings differ across categories and brands?
 - How do customer segments, gender and age groups contribute to revenue?

## Dashboard
A one-page interactive Power BI dashboard with filters for Month, Year and Order Status.

### Sales Analysis Dashboard

<img width="1152" alt="Sales Analysis Dashboard" src="https://github.com/datacraft-shubh/Sales-Analysis-/raw/305b07a9b421a44deffa09ad332c8fce297b0718/images/sales_dashboard.png" />

**Key KPIs:**

- Total Revenue : 	412.09M
- Unique Customers:	86.77K
- Total Orders:	294.46K
- Average Order Value :	1.40K
- Average Rating:	3.16

## Dataset

| Field | Detail |
|---|---|
| Source | new_retail_data3.csv |
| Dataset | retail_transactions |
| Platform | Kaggle |
| Analysis | Sales |

## Key Findings
 1. USA is the largest market. The USA (130M) and UK (87M) contribute about 53% of revenue.
 2. Electronics and Grocery lead the categories. Together they generate about 188M, or 46% of revenue.
 3. Water is the top product type. It brings in about 34M, ahead of Smartphone, Non-Fiction and Fiction (about 25M each).
 4. Cards drive most revenue. Credit and debit cards account for about 55%, while PayPal has the lowest share of the four main methods (20%).
 5. Revenue peaks in April. April (about 57M) is followed by January (about 51M) and August (about 45M).

## Business Recommendations
 1. Retain customers in these markets with loyalty offers, and test promotions in Germany, Australia and Canada.
 2. Keep these well stocked and use bundles to cross-sell Clothing, Books and Home Decor.
 3. Prioritise Water in inventory planning and try combo offers with other grocery items.
 4. Offer card rewards and test PayPal cashback to see whether it lifts usage.
 5. Plan stock and campaigns ahead of these months, after confirming that all months have comparable data.

## Project Structure

```text 

Retail Sales Analysis/
│
├── images/
│   └── sales_dashboard.png
│
├── sql_queries/
│   ├── Create tables and upload data.sql
│   ├── data cleaning.sql
│   └── sales analysis.sql
│
└── README.md

```

## Technical Approach
### SQL (MySQL)

##### Data loading

- Created the database and table
- Loaded the CSV with LOAD DATA INFILE
- Handled blank values and #VALUE! dates, and converted date formats with STR_TO_DATE()

##### Data cleaning

- Checked NULL and empty values
- Removed exact duplicates using ROW_NUMBER() and CTEs
- Checked for negative values
- Replaced missing text values with NA
- Filled missing months from the date
- Recalculated Total_Amount as Total_Purchases * Amount

### Sales analysis

##### Overall KPIs
Revenue by country, category, product type, brand, payment method, order status, feedback, gender, age group and customer segment
Yearly and monthly trends
Category-wise ratings

### Power BI
- KPI cards
- Column, bar, area and donut charts
- Category performance table
- Month, Year and Order Status slicers

## Data Limitations
- Some records have missing values.
- Revenue includes all order statuses unless filtered.
- Monthly totals can combine the same month from different years unless a Year is selected.
- Some brand names appear as spelled in the data or dashboard.


## Author

**Shubham Kumar**

GitHub: [https://github.com/datacraft-shubh](#)  
LinkedIn: [https://www.linkedin.com/in/shubham-kumar-5488a8267/](#)  
Power BI Dashboard: [Add Your Dashboard Link](#)
