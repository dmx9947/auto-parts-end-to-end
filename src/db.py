import os
from dotenv import load_dotenv
import mysql.connector

load_dotenv()


def get_conn():
    return mysql.connector.connect(
        host=os.getenv("DB_HOST"),
        port=int(os.getenv("DB_PORT", 3306)),
        user=os.getenv("DB_USER"),
        password=os.getenv("DB_PASSWORD"),
        database=os.getenv("DB_NAME")
    )


    return mysql.connector.connect(
        host=host,
        port=port,
        user=user,
        password=password,
        database=db,
    )


def fetch_all(sql, params=None):
    conn = get_conn()
    try:
        cur = conn.cursor(dictionary=True)
        cur.execute(sql, params or ())
        return cur.fetchall()
    finally:
        conn.close()


def fetch_one(sql, params=None):
    rows = fetch_all(sql, params)
    return rows[0] if rows else None


def exec_one(sql, params=None):
    conn = get_conn()
    try:
        cur = conn.cursor()
        cur.execute(sql, params or ())
        conn.commit()
        return cur.lastrowid
    finally:
        conn.close()


def ensure_service_inspection_table():
    sql = """
    CREATE TABLE IF NOT EXISTS service_inspection (
      id INT AUTO_INCREMENT PRIMARY KEY,
      make VARCHAR(80) NOT NULL,
      model VARCHAR(80) NOT NULL,
      year SMALLINT NOT NULL,
      age_years INT NOT NULL,
      mileage_km INT NOT NULL,
      note_text TEXT,
      squeal TINYINT NOT NULL DEFAULT 0,
      vibration TINYINT NOT NULL DEFAULT 0,
      pull TINYINT NOT NULL DEFAULT 0,
      needs_brake_pred TINYINT NOT NULL,
      created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
    );
    """
    conn = get_conn()
    try:
        cur = conn.cursor()
        cur.execute(sql)
        conn.commit()
    finally:
        conn.close()


def save_inspection(make, model, year, age_years, mileage_km, note_text, squeal, vibration, pull, pred):
    sql = """
    INSERT INTO service_inspection
    (make, model, year, age_years, mileage_km, note_text, squeal, vibration, pull, needs_brake_pred)
    VALUES (%s,%s,%s,%s,%s,%s,%s,%s,%s,%s);
    """
    return exec_one(sql, (make, model, year, age_years, mileage_km, note_text, squeal, vibration, pull, pred))


def get_fitment_parts(make: str, model: str, year: int):
    sql = """
    SELECT
      p.part_no,
      p.name AS part_name,
      b.name AS brand,
      c.name AS category,
      f.note AS fitment_note
    FROM part_fitment f
    JOIN vehicle v ON v.id = f.vehicle_id
    JOIN part p ON p.id = f.part_id
    JOIN brand b ON b.id = p.brand_id
    JOIN category c ON c.id = p.category_id
    WHERE v.make = %s AND v.model = %s
      AND %s BETWEEN v.year_from AND v.year_to
    ORDER BY c.name, p.part_no;
    """
    return fetch_all(sql, (make, model, year))


def get_brake_recommendations(limit: int = 5):
    sql = """
    SELECT part_no, part_name, brand, category, min_price, total_stock
    FROM v_catalog
    WHERE category = 'Brake'
    ORDER BY min_price ASC
    LIMIT %s;
    """
    return fetch_all(sql, (limit,))


def get_inventory_for_part(part_no: str):
    sql = """
    SELECT
      p.part_no,
      s.name AS supplier,
      w.name AS warehouse,
      i.qty,
      i.unit_price
    FROM inventory i
    JOIN part p ON p.id = i.part_id
    JOIN supplier s ON s.id = i.supplier_id
    LEFT JOIN warehouse w ON w.id = i.warehouse_id
    WHERE p.part_no = %s
    ORDER BY i.unit_price ASC;
    """
    return fetch_all(sql, (part_no,))


def get_part_id(part_no: str):
    row = fetch_one("SELECT id FROM part WHERE part_no=%s;", (part_no,))
    return row["id"] if row else None


def get_min_price(part_no: str):
    row = fetch_one("SELECT min_price FROM v_catalog WHERE part_no=%s;", (part_no,))
    return float(row["min_price"]) if row and row["min_price"] is not None else None


def create_order(customer_name: str, items):
    conn = get_conn()
    try:
        cur = conn.cursor()

        cur.execute(
            "INSERT INTO order_header(customer_name, order_date) VALUES (%s, CURDATE());",
            (customer_name,)
        )
        order_id = cur.lastrowid

        for part_no, qty in items:
            part_id = get_part_id(part_no)
            if part_id is None:
                raise ValueError(f"Unknown part_no: {part_no}")

            price = get_min_price(part_no)
            if price is None:
                raise ValueError(f"No price found for part_no: {part_no}")

            cur.execute(
                "INSERT INTO order_item(order_id, part_id, qty, price) VALUES (%s, %s, %s, %s);",
                (order_id, part_id, int(qty), float(price))
            )

        conn.commit()
        return order_id

    except Exception:
        conn.rollback()
        raise
    finally:
        conn.close()
