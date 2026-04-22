This project represents my journey in building a PC Sales Data Warehouse from raw transactional data into a structured Star Schema model.

I started with unstructured sales data and transformed it into meaningful insights by designing dimension tables such as customers, products, locations, and sales channels, along with a central fact table to capture key business metrics.

Throughout this project, I focused on:

Data modeling using star schema principles
Writing efficient SQL queries and stored procedures
Structuring data for reporting and analytics.


📁 REPOSITORY STRUCTURE
pc-sales-data-warehouse/
│
├── README.md
├── ERD/
│   └── star_schema_diagram.png
│
├── sql/
│   ├── 01_create_database.sql
│   ├── 02_dim_tables.sql
│   ├── 03_fact_table.sql
│   ├── 04_stored_procedures.sql
│   └── 05_load_data.sql
│
└── data/
    └── sample_data.csv

This project implements a **Star Schema Data Warehouse** for PC sales data using SQL Server.

## 🧱 Architecture
- Fact Table: fact_sales
- Dimension Tables:
  - dim_date
  - dim_customer
  - dim_channel
  - dim_make
  - dim_payment
  - dim_place
  - dim_salesperson
  - dim_store
    
⭐ STAR SCHEMA DESIGN
FACT TABLE:

fact_sales

DIMENSIONS:
dim_date
dim_customer
dim_channel
dim_make
dim_payment
dim_place
dim_salesperson
dim_store
## ⚙️ Features
- ETL using Stored Procedures
- Data normalization into star schema

## 📊 Use Cases
- Sales analysis
- Customer insights
- Product performance
- Regional trends

## 🚀 Tools Used
- SQL Server (SSMS)

## 📂 How to Run
1. Run `01_create_database.sql`
2. Run `02_dim_tables.sql`
3. Run `03_fact_table.sql`
4. Run stored procedures
5. Load data into fact table

## 👨‍💻 Author
Qaphelani Sphengane



