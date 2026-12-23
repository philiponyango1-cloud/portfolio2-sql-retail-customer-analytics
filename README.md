# Portfolio 2 — Retail Sales & Customer Analytics | SQL

## SQL-Based Business Intelligence, Customer Segmentation & Profitability Analysis

This project demonstrates end-to-end SQL analytics using PostgreSQL and pgAdmin, covering relational database design, business KPI tracking, customer segmentation, profitability, payment performance, and retail operations.

---

## Project Objectives

* Identify top revenue-generating customers and high-value buyer segments.
* Pinpoint the most profitable categories, products, and retail stores.
* Track sales trends, payment method performance, and failed transactions.
* Evaluate how returns, cancellations, and delivery speed affect customer satisfaction.
* Segment customers via RFM scoring to guide retention campaigns.

---

## Tools & Technologies

* PostgreSQL & pgAdmin
* SQL
* Microsoft Excel & CSV datasets
* Git & GitHub

---

## Database Structure

The relational schema connects seven core tables:
* `Customers`, `Products`, `Orders`, `Order Items`, `Payments`, `Stores`, and `Sales Staff`.

---

## SQL Skills Demonstrated

* Filtering & Aggregation (`SELECT`, `WHERE`, `GROUP BY`, `ORDER BY`, `CASE`)
* Multi-table Joins (`INNER JOIN`, `LEFT JOIN`)
* Advanced Querying (CTEs, subqueries, window functions, ranking, date functions)
* Business Modeling (revenue, profit margins, KPI metrics, RFM scoring)

---

## Analysis Areas & SQL Outputs

### 1. Retail Sales & Customer Analytics
Evaluates order patterns, basket sizes, and customer-level purchasing behavior across stores and time periods.

### 2. RFM Customer Segmentation
Scores customers on Recency, Frequency, and Monetary Value to separate loyal champions from at-risk buyers.
* [View 01: RFM Segment Summary →](https://github.com/philiponyango1-cloud/portfolio2-sql-retail-customer-analytics/blob/main/Portfolio2_SQL_Retail_Customer_Analytics/screenshots/02_rfm_segment_summary.png)
* [View 02: RFM Customer Segmentation →](https://github.com/philiponyango1-cloud/portfolio2-sql-retail-customer-analytics/blob/main/Portfolio2_SQL_Retail_Customer_Analytics/screenshots/04_rfm_customer_segmentation.png)

### 3. Profitability Analysis
Measures net margins and profit contribution across categories and individual products.
* [View 03: Profitability by Category →](https://github.com/philiponyango1-cloud/portfolio2-sql-retail-customer-analytics/blob/main/Portfolio2_SQL_Retail_Customer_Analytics/screenshots/05_profitability_by_category.png)
* [View 04: Profitability by Product →](https://github.com/philiponyango1-cloud/portfolio2-sql-retail-customer-analytics/blob/main/Portfolio2_SQL_Retail_Customer_Analytics/screenshots/06_profitability_by_product.png)

### 4. Payment Performance
Compares transaction volume across payment channels and diagnoses payment failure rates.
* [View 05: Payment Method Performance →](https://github.com/philiponyango1-cloud/portfolio2-sql-retail-customer-analytics/blob/main/Portfolio2_SQL_Retail_Customer_Analytics/screenshots/07_payment_method_performance.png)
* [View 06: Payment Failure Analysis →](https://github.com/philiponyango1-cloud/portfolio2-sql-retail-customer-analytics/blob/main/Portfolio2_SQL_Retail_Customer_Analytics/screenshots/08_payment_failure_analysis.png)

### 5. Returns, Cancellations & Order Status
Quantifies revenue leakage from canceled or returned orders across sales channels.
* [View 07: Order Status Impact →](https://github.com/philiponyango1-cloud/portfolio2-sql-retail-customer-analytics/blob/main/Portfolio2_SQL_Retail_Customer_Analytics/screenshots/09_order_status_impact.png)
* [View 08: Returns and Cancellations by Channel →](https://github.com/philiponyango1-cloud/portfolio2-sql-retail-customer-analytics/blob/main/Portfolio2_SQL_Retail_Customer_Analytics/screenshots/10_return_cancellation_by_channel.png)

### 6. Delivery & Customer Satisfaction
Evaluates how shipping timelines impact customer rating scores.
* [View 09: Delivery and Customer Satisfaction →](https://github.com/philiponyango1-cloud/portfolio2-sql-retail-customer-analytics/blob/main/Portfolio2_SQL_Retail_Customer_Analytics/screenshots/11_delivery_customer_satisfaction.png)

### 7. Product Performance
Uses SQL window functions to rank the top three revenue-driving items within every category.
* [View 10: Top 3 Products per Category →](https://github.com/philiponyango1-cloud/portfolio2-sql-retail-customer-analytics/blob/main/Portfolio2_SQL_Retail_Customer_Analytics/screenshots/12_top3_products_per_category.png)

### 8. Growth Analysis
Tracks year-over-year revenue and order expansion across periods.
* [View 11: Year-over-Year Growth →](https://github.com/philiponyango1-cloud/portfolio2-sql-retail-customer-analytics/blob/main/Portfolio2_SQL_Retail_Customer_Analytics/screenshots/13_year_over_year_growth.png)

### 9. Store Performance
Benchmarks commercial output across physical retail locations.
* [View 12: Store Performance →](https://github.com/philiponyango1-cloud/portfolio2-sql-retail-customer-analytics/blob/main/Portfolio2_SQL_Retail_Customer_Analytics/screenshots/14_store_performance.png)

---

## Repository Structure

```text
Portfolio2_SQL_Retail_Customer_Analytics/
│
├── data/
│   ├── customers.csv
│   ├── order_items.csv
│   ├── orders.csv
│   ├── payments.csv
│   ├── products.csv
│   ├── retail_portfolio_master.xlsx
│   ├── sales_staff.csv
│   └── stores.csv
│
├── docs/
│   ├── Data_Dictionary.pdf
│   ├── Key_Results.txt
│   ├── Screenshot_Index.txt
│   └── SQL_Query_Index.txt
│
├── screenshots/
│   ├── 01_tables_created_pgadmin.png
│   ├── 02_rfm_segment_summary.png
│   ├── 03_rfm_base_analysis.png
│   ├── 04_rfm_customer_segmentation.png
│   ├── 05_profitability_by_category.png
│   ├── 06_profitability_by_product.png
│   ├── 07_payment_method_performance.png
│   ├── 08_payment_failure_analysis.png
│   ├── 09_order_status_impact.png
│   ├── 10_return_cancellation_by_channel.png
│   ├── 11_delivery_customer_satisfaction.png
│   ├── 12_top3_products_per_category.png
│   ├── 13_year_over_year_growth.png
│   └── 14_store_performance.png
│
├── sql/
│   ├── 01_retail_database_schema.sql
│   ├── 02_load_csv_guide.sql
│   └── retail_portfolio_analysis.sql
│
├── README.pdf
└── README.md
```

---

## Author

**Dr. Philip O. Onyango, PhD**  
Data Analyst | Researcher | Scientific Data Analyst  
* **GitHub:** [https://github.com/philiponyango1-cloud](https://github.com/philiponyango1-cloud)
