import argparse
import os
import datetime
from dotenv import load_dotenv

import db
from feature_extraction import extract_flags
from ml_predict import load_model, predict_one


def get_int(prompt: str):
    while True:
        s = input(prompt).strip()
        try:
            return int(s)
        except ValueError:
            print("Please enter a number.")


def prompt_if_missing(args):
    if args.make is None:
        args.make = input("make: ").strip()
    if args.model is None:
        args.model = input("model: ").strip()
    if args.year is None:
        args.year = get_int("year: ")
    if args.mileage is None:
        args.mileage = get_int("mileage_km: ")
    if args.note is None:
        args.note = input("repair note: ").strip()
    return args


def main():
    load_dotenv()

    ap = argparse.ArgumentParser()
    ap.add_argument("--make")
    ap.add_argument("--model")
    ap.add_argument("--year", type=int)
    ap.add_argument("--mileage", type=int)
    ap.add_argument("--note")
    ap.add_argument("--model_path", default=os.getenv("MODEL_PATH", "models/brake_tree.joblib"))
    ap.add_argument("--recommend_limit", type=int, default=5)
    ap.add_argument("--save_inspection", action="store_true")
    ap.add_argument("--create_order", action="store_true")
    ap.add_argument("--customer_name", default="Demo Customer")
    ap.add_argument("--order_qty", type=int, default=1)
    args = ap.parse_args()

    args = prompt_if_missing(args)

    print("\n=== Fitment parts ===")
    fitment = db.get_fitment_parts(args.make, args.model, args.year)
    if not fitment:
        print("No fitment parts found.")
    else:
        for r in fitment:
            note = r.get("fitment_note") or ""
            print(f"{r['part_no']} | {r['part_name']} | {r['brand']} | {r['category']} {note}")

    squeal, vibration, pull = extract_flags(args.note)
    age_years = max(0, datetime.date.today().year - int(args.year))

    if not os.path.exists(args.model_path):
        print("\nModel file not found:", args.model_path)
        print("Train it first, example: python src/ml_train.py --data brake_service_dataset.csv --out models/brake_tree.joblib")
        return

    model = load_model(args.model_path)
    pred = predict_one(model, age_years, args.mileage, squeal, vibration, pull)

    print("\n=== Brake service prediction ===")
    print("age_years:", age_years)
    print("mileage_km:", args.mileage)
    print("flags (squeal, vibration, pull):", squeal, vibration, pull)
    print("needs_brake_pred:", pred)

    if args.save_inspection:
        try:
            db.ensure_service_inspection_table()
            row_id = db.save_inspection(
                args.make, args.model, args.year,
                age_years, args.mileage, args.note,
                squeal, vibration, pull, pred
            )
            print("Saved inspection id:", row_id)
        except Exception as e:
            print("Save inspection failed:", e)

    recs = []
    if pred == 1:
        print("\n=== Recommended brake parts (from v_catalog) ===")
        recs = db.get_brake_recommendations(limit=args.recommend_limit)
        if not recs:
            print("No brake recommendations found.")
        else:
            for i, r in enumerate(recs, start=1):
                print(f"{i}. {r['part_no']} | {r['part_name']} | min_price={r['min_price']} | stock={r['total_stock']}")

            best_part = recs[0]["part_no"]
            print("\n=== Inventory for cheapest brake part ===")
            inv = db.get_inventory_for_part(best_part)
            for r in inv[:10]:
                wh = r.get("warehouse") or ""
                print(f"{r['supplier']} | {wh} | qty={r['qty']} | price={r['unit_price']}")

    if args.create_order:
        try:
            if recs:
                part_no = recs[0]["part_no"]
            else:
                part_no = input("\npart_no to order: ").strip()

            order_id = db.create_order(args.customer_name, [(part_no, args.order_qty)])
            print("\nOrder created. order_id:", order_id)
            print("customer_name:", args.customer_name)
            print("item:", part_no, "qty:", args.order_qty)
        except Exception as e:
            print("Create order failed:", e)


if __name__ == "__main__":
    main()
