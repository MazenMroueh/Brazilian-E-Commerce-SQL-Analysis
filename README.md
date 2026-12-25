# 🛒 Brazilian E-Commerce SQL Analysis

### MySQL | Data Cleaning | SQL Analytics | Business Intelligence

An end-to-end SQL business intelligence project using the Brazilian E-Commerce Public Dataset by Olist.

This project focuses on analyzing Brazilian e-commerce transactions using MySQL. It explores sales performance, customer purchasing behavior, product categories, seller performance, payment trends, and delivery operations.

---

## 📌 Project Overview

The objective of this project is to transform raw e-commerce data into meaningful business insights through relational database design, data cleaning, and SQL-based analysis.

### Project Components

1. Relational Database Design
2. Data Import and Cleaning
3. Exploratory Data Analysis (EDA)
4. Sales and Revenue Analysis
5. Customer Behavior Analysis
6. Product Performance Analysis
7. Seller Performance Analysis
8. SQL Views and Stored Procedures
9. Database Indexing and Query Optimization

---

## 🎯 Project Objectives

The primary objectives are to:

1. Design a relational MySQL database using multiple interconnected datasets.
2. Identify missing values, duplicate records, and data inconsistencies.
3. Analyze revenue trends and sales performance.
4. Explore customer purchasing patterns and geographical distribution.
5. Identify top-performing products, categories, and sellers.
6. Analyze payment methods and delivery performance.
7. Improve query efficiency using indexes and optimization techniques.

---

## 📊 Dataset Description

Dataset: Brazilian E-Commerce Public Dataset by Olist

Source: https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce

The dataset contains information on approximately 100,000 orders placed across Brazilian marketplaces between 2016 and 2018.

It includes nine interconnected CSV datasets.

| Dataset | Description |
|---|---|
| Customers | Customer identifiers and geographical locations |
| Orders | Order status and purchase information |
| Order Items | Products, sellers, prices, and freight values |
| Products | Product categories and attributes |
| Sellers | Seller information and location |
| Payments | Payment methods and transaction values |
| Reviews | Customer ratings and feedback |
| Geolocation | Brazilian geographical coordinates |
| Category Translation | Portuguese-to-English product category translations |

---

## 🛠 Technologies Used

| Technology | Purpose |
|---|---|
| MySQL 8.0 | Relational database management |
| MySQL Workbench | Database development and administration |
| SQL | Data cleaning, querying, and analysis |
| Git | Version control |
| GitHub | Project documentation and repository hosting |

### SQL Skills Demonstrated

1. Relational Database Design
2. Primary and Foreign Keys
3. Data Import and Cleaning
4. Data Validation
5. Aggregate Functions
6. GROUP BY and HAVING
7. INNER JOIN and LEFT JOIN
8. Subqueries
9. SQL Views
10. Stored Procedures
11. Triggers
12. Indexing
13. Query Optimization using EXPLAIN

---

## 🗄 Database Schema

The database consists of nine interconnected tables representing relationships between customers, orders, products, sellers, payments, reviews, and geographical information.

![Database Schema](screenshots/database_schema.png)

The relational structure supports efficient querying and comprehensive analysis of e-commerce transactions.

---

## 📂 Project Structure

```text
Brazilian-E-Commerce-SQL-Analysis/
│
├── Dataset/
│   ├── olist_customers_dataset.csv
│   ├── olist_orders_dataset.csv
│   ├── olist_order_items_dataset.csv
│   ├── olist_products_dataset.csv
│   ├── olist_sellers_dataset.csv
│   ├── olist_order_payments_dataset.csv
│   ├── olist_order_reviews_dataset.csv
│   ├── olist_geolocation_dataset.csv
│   └── product_category_name_translation.csv
│
├── SQL/
│   ├── 01_Create_Database.sql
│   ├── 02_Create_Tables.sql
│   ├── 03_Insert_Data.sql
│   ├── 04_Data_Cleaning.sql
│   ├── 05_Business_Queries.sql
│   ├── 06_Views.sql
│   ├── 07_Stored_Procedure.sql
│   ├── 08_Triggers.sql
│   ├── 09_Indexes.sql
│   └── 10_Optimization.sql
│
├── documentation/
│   └── ecommerce_bi.mwb
│
├── screenshots/
│   ├── database_schema.png
│   ├── monthly_revenue.png
│   ├── top_product_categories.png
│   ├── top_sellers.png
│   ├── payment_method_distribution.png
│   ├── customer_distribution_by_state.png
│   └── view_monthly_revenue.png
│
├── README.md
├── LICENSE
└── .gitignore
```

---

## 📈 Business Analysis

### 1. Monthly Revenue Trends

Examines monthly sales performance to identify revenue patterns, fluctuations, and changes in business activity over time.

![Monthly Revenue](screenshots/monthly_revenue.png)

### 2. Product Category Performance

Identifies the product categories generating the highest revenue and examines their contribution to overall sales.

![Top Product Categories](screenshots/top_product_categories.png)

### 3. Seller Performance

Ranks sellers according to their revenue contribution and explores differences in sales performance.

![Top Sellers](screenshots/top_sellers.png)

### 4. Payment Method Analysis

Examines payment method usage, transaction frequency, and total payment values.

![Payment Method Distribution](screenshots/payment_method_distribution.png)

### 5. Customer Geographical Distribution

Analyzes customer distribution across Brazilian states to understand geographical purchasing patterns.

![Customer Distribution](screenshots/customer_distribution_by_state.png)

The screenshots illustrate example reports. Their results should be independently verified when reproducing the analysis.

---

## 📋 Business Questions

The analysis addresses several important business questions:

1. What is the total revenue generated?
2. How does revenue change monthly?
3. Which product categories generate the highest revenue?
4. Who are the highest-performing sellers?
5. Which customers contribute most to revenue?
6. What is the average order value?
7. Which payment methods are most frequently used?
8. Which geographical regions generate the highest sales?
9. What is the average delivery time?
10. How do freight charges vary across orders?
11. How are customers distributed across Brazilian states?
12. Which product categories receive the highest number of orders?

---

## ⚙️ Installation and Setup

### Requirements

1. MySQL Server 8.0 or later
2. MySQL Workbench
3. Git

### Step 1: Clone the Repository

```bash
git clone https://github.com/MazenMroueh/Brazilian-E-Commerce-SQL-Analysis.git
```

Navigate to the project directory:

```bash
cd Brazilian-E-Commerce-SQL-Analysis
```

### Step 2: Create the Database

Open MySQL Workbench and execute:

SQL/01_Create_Database.sql

### Step 3: Create Database Tables

Execute:

SQL/02_Create_Tables.sql

### Step 4: Import the Dataset

Update the CSV file paths in:

SQL/03_Insert_Data.sql

Ensure that the file paths correspond to the location of the Dataset folder on your computer.

Then execute the script.

Note: MySQL's LOAD DATA LOCAL INFILE may require additional configuration. Use this functionality only with trusted local database connections.

### Step 5: Execute the Remaining SQL Scripts

Run the scripts in the following order:

1. 04_Data_Cleaning.sql
2. 05_Business_Queries.sql
3. 06_Views.sql
4. 07_Stored_Procedure.sql
5. 08_Triggers.sql
6. 09_Indexes.sql
7. 10_Optimization.sql

Verify that each script executes successfully before proceeding.

### Step 6: Verify the Database

```sql
USE ecommerce_bi;

SHOW TABLES;

SELECT COUNT(*) AS total_orders
FROM orders;
```

---

## 💡 SQL Concepts and Techniques

### Database Management

1. Relational Database Design
2. Database Normalization
3. Primary and Foreign Keys
4. Data Integrity
### Data Preparation

1. CSV Data Import
2. Data Quality Checks
3. Missing Value Identification
4. Duplicate Detection
5. Data Cleaning

### Business Analytics

1. Aggregate Functions
2. Grouping and Filtering
3. Multi-table Joins
4. Revenue Analysis
5. Customer Analytics
6. Product and Seller Performance

### Advanced SQL

1. Views
2. Stored Procedures
3. Triggers
4. Indexing
5. Query Optimization
6. Execution Plan Analysis

---

## 🚀 Future Improvements

Future improvements could focus on:

1. Enhancing SQL query efficiency and validating analytical results.
2. Implementing advanced customer segmentation using RFM (Recency, Frequency, Monetary) analysis.
3. Exploring customer retention trends and repeat purchase behavior.
4. Evaluating logistics performance, delivery delays, and order fulfillment efficiency.
5. Developing data-driven recommendations to improve sales performance, customer experience, and operational efficiency.

---

## 📚 Dataset and Licensing

This project uses the Brazilian E-Commerce Public Dataset by Olist.

Dataset Source:
https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce

Dataset License: CC BY-NC-SA 4.0

See the repository's LICENSE file for applicable code licensing and copyright notices. Preserve those notices when redistributing included code.

---

## 👨‍💻 Repository Maintainer

Mazen Mroueh

Data Science | Data Analytics | SQL | Python | Machine Learning

LinkedIn: https://www.linkedin.com/in/mazen-k-mroueh-427667289/

GitHub: https://github.com/MazenMroueh

---

⭐ If you find this project useful, consider starring the repository.
