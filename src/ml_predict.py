import joblib
import pandas as pd

FEATURES = ["age_years", "mileage_km", "squeal", "vibration", "pull"]


def load_model(model_path: str):
    return joblib.load(model_path)


def predict_one(model, age_years: int, mileage_km: int, squeal: int, vibration: int, pull: int) -> int:
    row = pd.DataFrame([[age_years, mileage_km, squeal, vibration, pull]], columns=FEATURES)
    return int(model.predict(row)[0])
