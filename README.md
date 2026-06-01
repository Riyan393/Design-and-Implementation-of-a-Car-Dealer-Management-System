# Design and Implementation of a Car Dealer Management System

> Database Design & Implementation 

## Overview

A fully normalised relational database system designed and implemented for **DriveSmart Motors Ltd**, a fictional car dealership. The project covers the complete database lifecycle — from conceptual ER modelling through to a live PHP/HTML web application — with a strong emphasis on data governance, GDPR compliance, and analytical SQL querying.

---

## Key Highlights

- 🗂️ **5-entity relational schema** fully normalised to **Third Normal Form (3NF)**
- 🔗 **Referential integrity** enforced via primary keys, foreign keys, ENUM constraints, and CHECK constraints
- 📊 **10 analytical SQL queries** covering stock, revenue, staff performance, and multi-table joins
- 🌐 **Live PHP/HTML web application** integrated with MySQL via phpMyAdmin/XAMPP
- 🔒 **GDPR & UK Data Protection Act 2018** compliance section with RBAC and encryption policies
- 📋 Full **data dictionary**, ERD, and normalisation documentation

---

## Tech Stack

![MySQL](https://img.shields.io/badge/MySQL-Database-blue?logo=mysql)
![PHP](https://img.shields.io/badge/PHP-Backend-purple?logo=php)
![HTML](https://img.shields.io/badge/HTML-Frontend-orange?logo=html5)
![CSS](https://img.shields.io/badge/CSS-Styling-blue?logo=css3)
![phpMyAdmin](https://img.shields.io/badge/phpMyAdmin-DB%20Admin-orange)

**Stack:** MySQL · PHP · HTML · CSS · phpMyAdmin · XAMPP

---

## Database Schema

### Entities & Relationships

| Table | Description | Key Relationships |
|---|---|---|
| **CARS** | Vehicle inventory (Make, Model, Year, FuelType, Status) | 1:1 with SALES, 1:M with SERVICES |
| **CUSTOMERS** | Customer contact and identity details | 1:M with SALES |
| **STAFF** | Employee records with job titles | 1:M with SALES, 1:M with SERVICES |
| **SALES** | Transaction junction table (CarID, CustomerID, StaffID) | FK to CARS, CUSTOMERS, STAFF |
| **SERVICES** | Vehicle maintenance records with cost and notes | FK to CARS, STAFF |

### Normalisation
- **1NF** — Atomic attributes, single-valued fields, no repeating groups
- **2NF** — No partial dependencies; all non-key attributes depend on full primary key
- **3NF** — No transitive dependencies; all attributes depend only on primary key

---

## SQL Queries Implemented

| # | Query | Technique |
|---|---|---|
| 1 | List all cars available for sale | WHERE filter |
| 2 | List all cars that have been sold | JOIN (SALES + CARS) |
| 3 | Total sales revenue generated | SUM aggregate |
| 4 | Sales by a specific staff member | Multi-table JOIN |
| 5 | Cars with past service records | JOIN + date filter |
| 6 | Cars serviced after being sold | JOIN + conditional date logic |
| 7 | Customer purchase history | Multi-table JOIN + ORDER BY |
| 8 | Cars sold count per staff member | GROUP BY + COUNT + LEFT JOIN |
| 9 | Cars due for service | GROUP BY + HAVING + DATE_SUB |
| 10 | Most frequently serviced cars | GROUP BY + COUNT + ORDER BY |

---

## Web Application

The database was integrated into a live **PHP/HTML web application** (XAMPP/localhost) demonstrating:

- **Use Cases:** Add car, register customer, record sale, log service, view stock
- **Query Interface:** All 10 analytical queries accessible via the web front-end
- **Architecture:** MVC-style separation — HTML forms → PHP handlers → MySQL queries → rendered results

---

## Privacy & Security

- **RBAC (Role-Based Access Control)** — Sales, mechanic, and admin roles with differentiated permissions
- **Encryption** — Passwords hashed; sensitive fields encrypted at rest
- **GDPR & UK DPA 2018** — Data minimisation, right to erasure, lawful basis for processing documented
- **Backup Policies** — Scheduled dumps and business continuity planning outlined

---

## Project Structure

```
├── sql/
│   ├── Complete_SQL_File.sql      # Full DDL + DML + queries
│   └── cardealerdb.sql            # phpMyAdmin export with sample data
├── app/
│   ├── index.php                  # Main application entry
│   ├── cars.php                   # Car management module
│   ├── sales.php                  # Sales module
│   └── services.php               # Services module
├── docs/
│   └── Design_and_Implementation_Report.docx
└── README.md
```

---

## Sample Data

- **15 vehicles** (Toyota, Honda, Suzuki, Kia, Hyundai — Petrol, Diesel, Hybrid)
- **15 customers** across major Pakistani cities
- **15 staff members** (Sales Executives, Mechanics, Advisors, Supervisors)
- **12 sales records** with Cash/Card/Finance payment methods
- **15 service records** (Oil Changes, Engine Overhauls, Tyre Replacements, etc.)

---

## Author

**Riyan Ahmed Baig**
[LinkedIn](https://www.linkedin.com/in/riyan393) · [GitHub](https://github.com/Riyan393)

---
