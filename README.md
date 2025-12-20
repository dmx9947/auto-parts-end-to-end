# Auto Parts End-to-End Database + ML App (Project Part 4)

This repository contains my final end-to-end solution for the Database Systems course project.

The goal of this project is to connect database design, SQL queries, and a simple machine learning model into one working workflow.

The system supports:
- Storing structured data in a MySQL OLTP / ODS database
- Collecting an unstructured service note (free text)
- Using a machine learning model to predict whether brake service is needed
- Using SQL queries to recommend brake parts and check inventory
- Optionally saving inspections and creating orders

---

## Work from Earlier Parts

### Part 2 – Logical Database Design

In Part 2, I designed the ER / EER model and defined the business rules for the auto parts domain.

The logical schema includes entities such as:
- part
- brand
- category
- vehicle
- supplier
- inventory
- order_header
- order_item

The relationships were normalized and refined to reduce redundancy and improve data consistency before physical implementation.

---

### Part 3 – Physical Database Implementation

In Part 3, I implemented the physical MySQL database based on the Part 2 logical design.

This includes:
- Table creation with primary keys and foreign keys
- Constraints and indexes
- Sample test data for validation
- SQL views for reporting and application queries

A key view created in Part 3 is:
- `v_catalog`, which aggregates part, brand, category, price, and stock information

---

## Part 4 – End-to-End Application

In Part 4, I built a working end-to-end program that connects:
- The MySQL database
- SQL queries and views
- A machine learning model
- A command-line application workflow

The application allows a user to input vehicle information and a service note, then receive database-driven and ML-driven results.

---

## Repository Structure

---

## What is in this report

- `src/`
  - `app_cli.py` : main CLI workflow
  - `db.py` : MySQL queries and database functions
  - `feature_extraction.py` : convert note text to features
  - `ml_train.py` : train and save the ML model
  - `ml_predict.py` : load model and predict
- `sql/`
  - `service_inspection.sql` : creates the new Part 4 table
- `models/`
  - `brake_tree.joblib` : saved ML model (created by training)
- `requirements.txt` : Python packages
- `.env.example` : sample environment file (do not put real passwords here)

## Prerequisites

- Python 3.10+ (I used Python 3.12)
- MySQL 8 (local instance is fine)
- MySQL Workbench (recommended)

## Database setup (MySQL)

### 1) Create schema

Create a schema named `auto_parts`.

### 2) Import the Part 3 database dump

Import the Part 3 SQL dump file into MySQL (example file name: `auto_parts_p3_dump.sql`).
This creates tables like `part`, `vehicle`, `inventory`, `order_header`, and the view `v_catalog`.

### 3) Add the Part 4 table

Run:

```
mysql -u root -p auto_parts < sql/service_inspection.sql
```

Or open the SQL file in MySQL Workbench and execute it.

### 4) Create an application DB user (recommended)

Log in as root and run:

```
CREATE USER IF NOT EXISTS 'app_user'@'localhost' IDENTIFIED BY 'YOUR_PASSWORD';
GRANT ALL PRIVILEGES ON auto_parts.* TO 'app_user'@'localhost';
FLUSH PRIVILEGES;
```

## Python setup

From the project root folder:

### 1) Create and activate a virtual environment

Windows PowerShell:

```
python -m venv .venv
.\.venv\Scripts\Activate.ps1
```

### 2) Install packages

```
pip install -r requirements.txt
```

## Create your local `.env` file

1) Copy `.env.example` and rename to `.env`
2) Fill your DB settings

Example:

```
DB_HOST=localhost
DB_PORT=3306
DB_USER=app_user
DB_PASSWORD=PASSWORD
DB_NAME=auto_parts
MODEL_PATH=models/brake_tree.joblib
```

Important:
- Do not upload `.env` to GitHub (it contains secrets).
- Only upload `.env.example`.

## Train the machine learning model

The dataset file is `brake_service_dataset.csv`.

Train and save the model:

```
python src/ml_train.py --data brake_service_dataset.csv --out models/brake_tree.joblib
```

If you collect more inspection records later, you can update the CSV and run training again (re-train).

## Run the end-to-end application

Example run:

```
python src/app_cli.py --make Toyota --model Corolla --year 2019 --mileage 90000 --note "brake squeal and vibration" --save_inspection --create_order
```

What it does:
1) Shows fitment parts from the database
2) Predicts brake service using the ML model
3) If brake service is likely, recommends brake parts from `v_catalog`
4) Shows inventory for the cheapest brake part
5) Saves the inspection (optional)
6) Creates an order (optional)

---

### Relevant SQL files
- `Auto_part_Tai_p2.sql`  
  Contains the schema definitions, table structures, relationships, and views from Part 2 and Part 3.
- `sql/service_inspection.sql`  
  Adds the inspection table used by the Part 4 end-to-end application.

These SQL files allow the database to be recreated before running the Part 4 application.

