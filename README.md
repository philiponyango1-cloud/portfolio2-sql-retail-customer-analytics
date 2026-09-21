# Portfolio 2 — Retail Sales & Customer Analytics | SQL

## SQL-Based Business Intelligence, Customer Segmentation & Profitability Analysis

This project is an end-to-end SQL analytics portfolio demonstrating relational database design, data preparation, business KPI analysis, customer segmentation, profitability analysis, payment performance, operational analysis, and advanced customer analytics.

The project transforms transactional retail data into actionable business intelligence using SQL and PostgreSQL/pgAdmin.

---

## Project Objectives

The analysis was designed to answer key business questions including:

- Which customers generate the most value?
- Which customer segments contribute most to revenue?
- Which products and categories are most profitable?
- Which products perform best within each category?
- How do stores compare in sales performance?
- How has business performance changed over time?
- Which payment methods perform best?
- Where are payment failures occurring?
- How do returns and cancellations affect business performance?
- How does delivery performance relate to customer satisfaction?
- Which customers show signs of declining engagement?
- How can RFM analysis support customer retention strategies?

---

## Tools & Technologies

- PostgreSQL
- pgAdmin
- SQL
- Microsoft Excel
- CSV datasets
- Git
- GitHub

---

## Database Structure

The relational retail database includes core business entities such as:

- Customers
- Products
- Orders
- Order Items
- Payments
- Stores
- Sales Staff

The database structure supports customer, transaction, product, payment, store, and operational analysis.

---

## SQL Skills Demonstrated

This project demonstrates practical use of:

- SELECT statements
- WHERE filtering
- GROUP BY
- ORDER BY
- Aggregate functions
- CASE expressions
- INNER JOIN and LEFT JOIN
- Common Table Expressions (CTEs)
- Subqueries
- Window functions
- Date-based analysis
- Customer-level aggregation
- Revenue calculations
- Profitability calculations
- Ranking
- RFM segmentation
- Business KPI development

---

## Analysis Areas

### 1. Retail Sales Analysis

SQL queries were used to evaluate transactional sales performance and identify patterns across customers, products, stores, and time periods.

### 2. Customer Analytics

Customer-level analysis identifies valuable customers and differences in purchasing behaviour.

### 3. RFM Customer Segmentation

Customers were evaluated using:

- **Recency** — how recently a customer purchased
- **Frequency** — how often the customer purchased
- **Monetary Value** — how much value the customer generated

RFM segmentation provides a structured approach for identifying high-value customers, loyal customers, developing customers, and customers requiring retention attention.

![RFM Segment Summary](screenshots/02_rfm_segment_summary.png)

![RFM Customer Segmentation](screenshots/04_rfm_customer_segmentation.png)

---

## Profitability Analysis

Profitability was analysed at both category and product level to identify the strongest contributors to business performance.

![Profitability by Category](screenshots/05_profitability_by_category.png)

![Profitability by Product](screenshots/06_profitability_by_product.png)

---

## Payment Performance

Payment analysis evaluates the contribution and performance of different payment methods and investigates unsuccessful transactions.

![Payment Method Performance](screenshots/07_payment_method_performance.png)

![Payment Failure Analysis](screenshots/08_payment_failure_analysis.png)

---

## Returns, Cancellations & Order Status

Operational SQL analysis was used to investigate order outcomes and the business impact of returns and cancellations.

![Order Status Impact](screenshots/09_order_status_impact.png)

![Returns and Cancellations by Channel](screenshots/10_return_cancellation_by_channel.png)

---

## Delivery & Customer Satisfaction

Delivery performance was compared with customer satisfaction indicators to support operational decision-making.

![Delivery and Customer Satisfaction](screenshots/11_delivery_customer_satisfaction.png)

---

## Product Performance

Products were ranked within their respective categories to identify leading products.

![Top 3 Products per Category](screenshots/12_top3_products_per_category.png)

---

## Growth Analysis

Year-over-year analysis was used to evaluate changes in business performance over time.

![Year-over-Year Growth](screenshots/13_year_over_year_growth.png)

---

## Store Performance

Store-level analysis compares performance across retail locations and helps identify differences in commercial performance.

![Store Performance](screenshots/14_store_performance.png)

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

## Supporting Documentation

The repository includes additional professional documentation:

- **Data Dictionary** — definitions and structure of the analytical data
- **SQL Query Index** — guide to the SQL analyses
- **Screenshot Index** — guide to the analytical outputs
- **Key Results** — summary of major analytical findings
- **README PDF** — portable project documentation

---

## Business Applications

The SQL analysis demonstrates how transactional retail data can support:

- Sales performance monitoring
- Customer segmentation
- Customer retention strategies
- Product portfolio management
- Profitability management
- Payment performance monitoring
- Store performance assessment
- Return and cancellation analysis
- Operational improvement
- Management decision-making

---

## Portfolio Focus

This project demonstrates the ability to move beyond basic SQL querying and use relational data to answer practical business questions.

It combines database development, SQL analysis, customer analytics, profitability assessment, RFM segmentation, operational analysis, and business interpretation in a reproducible portfolio project.

---

## Author

**Dr. Philip O. Onyango, PhD**  
Data Analyst | Researcher | Scientific Data Analyst