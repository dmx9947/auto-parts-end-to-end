# Auto Parts End-to-End Database + ML App (Project Part 4)

This repo is my final “end-to-end” solution for the Database Systems project.

The idea is simple:
- Store structured data in a MySQL (OLTP/ODS) database.
- Collect an unstructured service note (free text).
- Use a small machine learning model to predict if brake service is needed.
- Use SQL queries to recommend brake parts and show inventory.
- Optionally save the inspection and create an order.

## What is in this repo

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


