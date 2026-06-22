# SQL Business Intelligence Project

## Overview

This project demonstrates how SQL can be used to perform business intelligence and sales analysis using a relational database. The database stores information about customers, products, and orders, and uses analytical SQL queries to generate business insights.

## Features

* Relational database design using MySQL
* Three related tables with foreign key relationships
* Sample sales data
* Business intelligence queries
* Revenue analysis
* Customer analysis
* Product performance analysis

## Database Schema

### Customers

| Column       | Type         |
| ------------ | ------------ |
| CustomerID   | INT          |
| CustomerName | VARCHAR(100) |
| Country      | VARCHAR(50)  |

### Products

| Column      | Type          |
| ----------- | ------------- |
| ProductID   | INT           |
| ProductName | VARCHAR(100)  |
| Price       | DECIMAL(10,2) |

### Orders

| Column     | Type |
| ---------- | ---- |
| OrderID    | INT  |
| CustomerID | INT  |
| ProductID  | INT  |
| Quantity   | INT  |
| OrderDate  | DATE |

Foreign keys connect Orders to both Customers and Products.

## Technologies Used

* MySQL
* MySQL Workbench
* SQL
* Visual Studio Code
* Git and GitHub

## Business Questions Answered

### Top Customers by Spending

Determines which customers generate the most revenue.

### Top Selling Products

Identifies the products with the highest number of units sold.

### Revenue by Country

Analyzes revenue generated from each country.

### Monthly Revenue

Tracks revenue trends over time.

### Average Order Value

Calculates the average value of an order.

### Number of Orders per Customer

Shows customer activity and purchasing frequency.

### Highest Revenue Product

Determines which product contributes the most revenue.

## Sample Query

```sql
SELECT
    CustomerName,
    SUM(Quantity * Price) AS TotalSpent
FROM Orders
JOIN Customers
    ON Orders.CustomerID = Customers.CustomerID
JOIN Products
    ON Orders.ProductID = Products.ProductID
GROUP BY CustomerName
ORDER BY TotalSpent DESC;
```

## Project Structure

```
sql-business-intelligence/
│
├── sql
│   ├── create_tables.sql
│   ├── insert_data.sql
│   └── analysis_queries.sql
│
├── screenshots
│   ├── top_customers.png
│   ├── top_products.png
│   ├── revenue_by_country.png
│   ├── monthly_revenue.png
│   ├── average_order_value.png
│   ├── orders_per_customer.png
│   └── highest_revenue_product.png
│
└── README.md
```

## Future Improvements

* Add larger datasets
* Create views and stored procedures
* Implement window functions
* Add customer segmentation analysis
* Build a dashboard using Python or Power BI

## Author

Kaynaan Nuur
