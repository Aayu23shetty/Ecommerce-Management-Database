# 🛒 E-Commerce Management Database

A PostgreSQL-based Database Management System (DBMS) project that simulates the backend database of an e-commerce platform. The project demonstrates database design, normalization, SQL operations, transaction management, indexing, constraints, and role-based access control using PostgreSQL.

---

## 📌 Project Overview

This project was developed to design and implement a relational database capable of managing the core operations of an e-commerce platform. It provides a structured backend for storing and managing customer information, products, categories, shopping carts, orders, and payments while maintaining data integrity and efficient query performance.

The database demonstrates the practical implementation of SQL concepts including joins, aggregate functions, views, indexes, constraints, transactions, and user privilege management.

---

## 🚀 Features

* Relational database designed using PostgreSQL
* Normalized database schema
* Customer, Product, Category, Cart, Order and Payment management
* Primary Key & Foreign Key relationships
* CHECK and UNIQUE constraints
* SQL Views
* Indexing for faster query execution
* Transaction Control Language (TCL)
* Data Control Language (DCL)
* Complex SQL queries using Joins, Aggregate Functions, Sorting and Grouping

---

## 🛠️ Tech Stack

* PostgreSQL 17
* SQL
* pgAdmin 4

---

## 📂 Project Structure

```
Ecommerce-Management-Database/
│
├── README.md
├── schema.sql
├── data.sql
├── queries.sql
├── ecommerce.sql
└── DBMS_Project_Report.pdf
```

---

## 🗄️ Database Schema

The database consists of six main tables:

### Customer

Stores customer information including name, email, phone number and address.

### Category

Stores product categories.

### Product

Stores product details including price, stock availability, category and rating.

### Orders

Stores customer orders and their current status.

### Cart

Stores products added to customers' shopping carts.

### Payment

Stores payment details corresponding to customer orders.

---

## 🔗 Entity Relationships

* One Customer → Many Orders
* One Customer → Many Cart Items
* One Category → Many Products
* One Product → Many Cart Items
* One Order → One Payment

---

## 📋 SQL Concepts Implemented

### Basic SQL

* SELECT
* INSERT
* CREATE
* DROP

### Filtering

* WHERE
* LIKE
* BETWEEN
* AND
* OR
* NOT

### Aggregate Functions

* COUNT()
* SUM()
* AVG()
* MIN()
* MAX()

### Sorting & Grouping

* ORDER BY
* GROUP BY

### Joins

* INNER JOIN
* LEFT JOIN
* RIGHT JOIN
* FULL OUTER JOIN
* Multiple Table JOIN

### Constraints

* PRIMARY KEY
* FOREIGN KEY
* UNIQUE
* CHECK

### Views

* order_summary
* product_info

### Indexing

* Single-column Index
* Composite Index

### Transaction Control

* BEGIN
* COMMIT
* ROLLBACK
* SAVEPOINT
* SET TRANSACTION

### Access Control

* CREATE ROLE
* CREATE USER
* GRANT
* REVOKE

---

## 📊 Sample Tables

* Customer
* Category
* Product
* Orders
* Cart
* Payment

---

## ▶️ How to Run

### Clone the repository

```bash
git clone https://github.com/your-username/Ecommerce-Management-Database.git
```

### Open PostgreSQL

Launch PostgreSQL or pgAdmin.

### Create a database

```sql
CREATE DATABASE ecommerce;
```

### Execute the schema

```sql
\i schema.sql
```

### Insert sample data

```sql
\i data.sql
```

### Run SQL queries

```sql
\i queries.sql
```

---

## 📸 Database Design

The project includes:

* Entity Relationship (ER) Diagram
* Schema Diagram
* Database Tables
* Query Outputs

These can be found in the project report.

---

## 🎯 Learning Outcomes

Through this project, the following concepts were implemented and practiced:

* Relational Database Design
* Database Normalization
* SQL Query Writing
* Joins and Aggregate Functions
* Views and Indexing
* Constraint Management
* Transaction Control
* Database Security using Roles and Privileges
* PostgreSQL Database Administration

---

## 👩‍💻 Author

**Ayushi Shetty**

B.Tech Artificial Intelligence
Usha Mittal Institute of Technology
SNDT Women's University, Mumbai

GitHub: https://github.com/Aayu23shetty

LinkedIn: *(Add your LinkedIn profile here if desired)*

---

## 📄 License

This project is intended for educational and academic purposes.
