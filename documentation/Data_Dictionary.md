# 📚 Data Dictionary

## Brazilian E-Commerce SQL Analysis

### 📌 Overview

This document provides a detailed description of the datasets, tables, columns, and relationships used in the Brazilian E-Commerce SQL Analysis project.

The project uses the Brazilian E-Commerce Public Dataset by Olist, containing approximately 100,000 orders placed across Brazilian marketplaces between 2016 and 2018.

The database consists of nine interconnected datasets covering customers, orders, products, sellers, payments, reviews, and geographical information.

---

## 📊 Dataset Summary

| Table | Source File | Description |
|---|---|---|
| customers | olist_customers_dataset.csv | Customer identifiers and locations |
| orders | olist_orders_dataset.csv | Order details and delivery timestamps |
| order_items | olist_order_items_dataset.csv | Purchased products, prices, and freight |
| products | olist_products_dataset.csv | Product information and attributes |
| sellers | olist_sellers_dataset.csv | Seller identification and location |
| payments | olist_order_payments_dataset.csv | Payment methods and transaction values |
| reviews | olist_order_reviews_dataset.csv | Customer reviews and ratings |
| geolocation | olist_geolocation_dataset.csv | Brazilian geographical coordinates |
| category_translation | product_category_name_translation.csv | Product category translations |

---

# 🗄 Database Tables and Column Descriptions

## 1. Customers

Source File: olist_customers_dataset.csv

Description:

Contains customer identifiers and geographical information.

A customer may have multiple purchases associated with the same customer_unique_id, while customer_id identifies the customer record associated with an individual order.

| Column | Description |
|---|---|
| customer_id | Identifier used to associate a customer record with an order |
| customer_unique_id | Unique identifier representing a customer across purchases |
| customer_zip_code_prefix | First five digits of the customer's ZIP code |
| customer_city | Customer's city |
| customer_state | Customer's Brazilian state abbreviation |

Primary Key:

customer_id

Relationship:

customers.customer_id → orders.customer_id

---

## 2. Orders

Source File: olist_orders_dataset.csv

Description:

Contains details about customer orders, order status, and important timestamps associated with purchasing and delivery.

| Column | Description |
|---|---|
| order_id | Unique identifier for each order |
| customer_id | Identifier connecting the order to a customer |
| order_status | Current or final status of the order |
| order_purchase_timestamp | Date and time when the order was placed |
| order_approved_at | Date and time when payment approval occurred |
| order_delivered_carrier_date | Date and time when the order was handed to the logistics carrier |
| order_delivered_customer_date | Date and time when the order was delivered to the customer |
| order_estimated_delivery_date | Estimated delivery date communicated to the customer |

Primary Key:

order_id

Foreign Key:

customer_id

Relationships:

orders.customer_id → customers.customer_id

orders.order_id → order_items.order_id

orders.order_id → payments.order_id

orders.order_id → reviews.order_id

---

## 3. Order Items

Source File: olist_order_items_dataset.csv

Description:

Contains product-level information for each order, including seller information, item prices, and freight charges.

An order can contain multiple products, and individual items can be fulfilled by different sellers.

| Column | Description |
|---|---|
| order_id | Identifier of the associated order |
| order_item_id | Sequential item number within the order |
| product_id | Identifier of the purchased product |
| seller_id | Identifier of the seller responsible for the item |
| shipping_limit_date | Deadline for the seller to hand over the item for shipping |
| price | Price of the purchased item in Brazilian Real (BRL) |
| freight_value | Freight charge associated with the item in Brazilian Real (BRL) |

Composite Identifier:

order_id + order_item_id

Relationships:

order_items.order_id → orders.order_id

order_items.product_id → products.product_id

order_items.seller_id → sellers.seller_id

---

## 4. Products

Source File: olist_products_dataset.csv

Description:

Contains product characteristics, including category information, dimensions, weight, and descriptive attributes.

| Column | Description |
|---|---|
| product_id | Unique product identifier |
| product_category_name | Product category name in Portuguese |
| product_name_lenght | Length of the product name |
| product_description_lenght | Length of the product description |
| product_photos_qty | Number of product images |
| product_weight_g | Product weight in grams |
| product_length_cm | Product length in centimeters |
| product_height_cm | Product height in centimeters |
| product_width_cm | Product width in centimeters |

Note:

The original CSV uses the spelling "lenght" rather than "length" in the product name and description columns.

The SQL database schema may use corrected column names. Always verify the actual table definitions before running queries.

Primary Key:

product_id

Relationships:

products.product_id → order_items.product_id

products.product_category_name → category_translation.product_category_name

---

## 5. Sellers

Source File: olist_sellers_dataset.csv

Description:

Contains seller identification and geographical information.

| Column | Description |
|---|---|
| seller_id | Unique identifier for each seller |
| seller_zip_code_prefix | First five digits of the seller's ZIP code |
| seller_city | City where the seller is located |
| seller_state | Brazilian state where the seller is located |

Primary Key:

seller_id

Relationship:

sellers.seller_id → order_items.seller_id

---

## 6. Payments

Source File: olist_order_payments_dataset.csv

Description:

Contains information about payment methods, payment sequences, installments, and transaction amounts.

An order may have multiple payment records.

| Column | Description |
|---|---|
| order_id | Identifier of the associated order |
| payment_sequential | Sequence number of the payment associated with the order |
| payment_type | Payment method used |
| payment_installments | Number of payment installments |
| payment_value | Payment amount in Brazilian Real (BRL) |

Payment Methods:

- Credit Card
- Debit Card
- Boleto
- Voucher
- Not Defined

Composite Identifier:

order_id + payment_sequential

Relationship:

payments.order_id → orders.order_id

---

## 7. Reviews

Source File: olist_order_reviews_dataset.csv

Description:

Contains customer satisfaction ratings and review information.

| Column | Description |
|---|---|
| review_id | Identifier assigned to the review |
| order_id | Identifier of the associated order |
| review_score | Customer satisfaction rating from 1 to 5 |
| review_comment_title | Optional review title |
| review_comment_message | Optional written customer feedback |
| review_creation_date | Date when the review invitation was sent or created |
| review_answer_timestamp | Date and time when the customer answered the review |

Review Score Interpretation:

| Score | Rating |
|---|---|
| 1 | Very Low |
| 2 | Low |
| 3 | Moderate |
| 4 | High |
| 5 | Very High |

Note:

The interpretation labels above are descriptive categories. The dataset stores the original numerical review scores.

Relationship:

reviews.order_id → orders.order_id

Review identifiers should not automatically be assumed to be unique without validating the data and database schema.

---

## 8. Geolocation

Source File: olist_geolocation_dataset.csv

Description:

Contains geographical coordinates associated with Brazilian ZIP code prefixes.

| Column | Description |
|---|---|
| geolocation_zip_code_prefix | First five digits of the geographical ZIP code |
| geolocation_lat | Latitude coordinate |
| geolocation_lng | Longitude coordinate |
| geolocation_city | City associated with the ZIP code |
| geolocation_state | Brazilian state abbreviation |

Important Notes:

- A ZIP code prefix may appear in multiple geolocation records.
- Geolocation coordinates should not be assumed to uniquely identify customers or sellers.
- Geographical joins may require preprocessing or aggregation to prevent duplicate records.

Potential Relationships:

geolocation.geolocation_zip_code_prefix ↔ customers.customer_zip_code_prefix

geolocation.geolocation_zip_code_prefix ↔ sellers.seller_zip_code_prefix

These are geographical matching relationships rather than guaranteed one-to-one database relationships.

---

## 9. Product Category Translation

Source File: product_category_name_translation.csv

Description:

Provides English translations of Portuguese product category names.

| Column | Description |
|---|---|
| product_category_name | Product category name in Portuguese |
| product_category_name_english | Product category translated into English |

Relationship:

category_translation.product_category_name → products.product_category_name

Purpose:

Supports more readable product-category analysis and reporting.

---

# 🔗 Database Relationships

The primary analytical relationships are:

| Parent Table | Child Table | Join Column |
|---|---|---|
| customers | orders | customer_id |
| orders | order_items | order_id |
| orders | payments | order_id |
| orders | reviews | order_id |
| products | order_items | product_id |
| sellers | order_items | seller_id |
| category_translation | products | product_category_name |

Additional geographical relationships can be established through ZIP code prefixes.

---

# 📐 Data Types and Measurement Units

The following are recommended logical data types. Exact MySQL data types, lengths, and nullability constraints must be verified against the database creation scripts.

| Data Category | Suggested Type | Example |
|---|---|---|
| Customer identifiers | VARCHAR | customer_id |
| Order identifiers | VARCHAR | order_id |
| Product identifiers | VARCHAR | product_id |
| Seller identifiers | VARCHAR | seller_id |
| City names | VARCHAR | customer_city |
| State abbreviations | CHAR(2) | customer_state |
| Order timestamps | DATETIME | order_purchase_timestamp |
| Monetary amounts | DECIMAL | payment_value |
| Product weight | DECIMAL or INT | product_weight_g |
| Product dimensions | DECIMAL | product_length_cm |
| Review scores | INT | review_score |
| Geographic coordinates | DECIMAL | geolocation_lat |

### Measurement Units

| Variable | Unit |
|---|---|
| Product Price | Brazilian Real (BRL) |
| Payment Value | Brazilian Real (BRL) |
| Freight Value | Brazilian Real (BRL) |
| Product Weight | Grams (g) |
| Product Length | Centimeters (cm) |
| Product Width | Centimeters (cm) |
| Product Height | Centimeters (cm) |
| Latitude | Decimal Degrees |
| Longitude | Decimal Degrees |
| Review Score | Integer from 1 to 5 |

---

# 🧹 Data Quality Considerations

Several data quality checks are important before performing business analysis.

### 1. Missing Values

Some columns may contain missing values, particularly:

- Product descriptions
- Product dimensions
- Review titles
- Review comments
- Delivery timestamps

Missing values should be identified and handled according to their analytical significance.

### 2. Duplicate Records

Check for duplicate identifiers and unexpected repeated records.

Pay particular attention to:

- Order identifiers
- Customer identifiers
- Product identifiers
- Seller identifiers
- Review identifiers

Some repeated identifiers are expected because of one-to-many relationships and should not automatically be removed.

### 3. Date Consistency

Verify that order timestamps follow logical chronological relationships.

For example:

Order Purchase Date ≤ Order Delivery Date

Delivery timestamps may be missing for orders that were not delivered.

### 4. Monetary Validation

Inspect the following columns for invalid, unexpected, or inconsistent values:

- price
- freight_value
- payment_value

Zero or unusual values should be investigated before being changed or excluded.

### 5. Geographical Consistency

Check customer and seller location information for:

- Missing state values
- Inconsistent city names
- ZIP code formatting differences
- Multiple geographical records associated with the same ZIP code prefix

---

# 📈 Analytical Applications

The database supports several business analytics activities.

### Sales Analysis

- Total Revenue
- Monthly Revenue Trends
- Average Order Value
- Product Category Revenue
- Revenue by State

### Customer Analysis

- Customer Distribution
- Customer Purchasing Behavior
- Repeat Purchase Analysis
- Customer Segmentation
- Customer Satisfaction

### Product Analysis

- Best-Selling Products
- Product Category Performance
- Product Revenue Contribution
- Product Characteristics

### Seller Analysis

- Seller Revenue
- Seller Performance
- Seller Geographical Distribution
- Seller Order Volume

### Delivery Analysis

- Average Delivery Time
- Delivery Delays
- Freight Charges
- Regional Delivery Performance

### Payment Analysis

- Payment Method Distribution
- Transaction Values
- Payment Installments
- Payment Trends

---

# ⚠️ Important Analytical Notes

### Revenue Calculation

The definition of revenue depends on the business question.

For example:

- Item sales value can be calculated using order_items.price.
- Freight costs are recorded separately in order_items.freight_value.
- Payment totals are recorded in payments.payment_value.

These measures should not be treated as interchangeable without defining the analytical objective.

### Avoiding Duplicate Revenue

Joining orders, order_items, and payments can multiply records because these tables contain one-to-many relationships.

Aggregate data at the appropriate level before combining tables to avoid overstating revenue or transaction counts.

### Customer Identification

Use customer_unique_id when analyzing customers across multiple purchases.

customer_id identifies customer records associated with individual orders.

### Geographic Analysis

Geolocation records may contain multiple coordinates for the same ZIP prefix.

Prepare or aggregate geographical data before joining it with customer or seller information.

### Customer Reviews

Review scores range from 1 to 5.

Review comments may be missing even when a numerical review score exists.

---

# 📚 Dataset Source

Dataset Name:

Brazilian E-Commerce Public Dataset by Olist

Source:

https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce

Dataset Period:

2016–2018

Dataset License:

CC BY-NC-SA 4.0

---

# 👨‍💻 Repository Maintainer

Mazen Mroueh

Data Science | Data Analytics | SQL | Python | Machine Learning

GitHub:

https://github.com/MazenMroueh
