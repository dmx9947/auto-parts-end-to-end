import argparse
import joblib
import pandas as pd
from sklearn.model_selection import train_test_split
from sklearn.tree import DecisionTreeClassifier
from sklearn.metrics import accuracy_score, confusion_matrix, classification_report

FEATURES = ["age_years", "mileage_km", "squeal", "vibration", "pull"]
LABEL = "needs_brake"


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--data", required=True)
    ap.add_argument("--out", default="models/brake_tree.joblib")
    ap.add_argument("--max_depth", type=int, default=4)
    ap.add_argument("--test_size", type=float, default=0.3)
    ap.add_argument("--seed", type=int, default=42)
    args = ap.parse_args()

    df = pd.read_csv(args.data)

    X = df[FEATURES]
    y = df[LABEL]

    X_train, X_test, y_train, y_test = train_test_split(
        X, y,
        test_size=args.test_size,
        random_state=args.seed,
        stratify=y
    )

    clf = DecisionTreeClassifier(max_depth=args.max_depth, random_state=args.seed)
    clf.fit(X_train, y_train)

    y_pred = clf.predict(X_test)

    acc = accuracy_score(y_test, y_pred)
    cm = confusion_matrix(y_test, y_pred)

    print("Accuracy:", round(acc, 3))
    print("Confusion matrix:")
    print(cm)
    print("Report:")
    print(classification_report(y_test, y_pred, digits=3))

    joblib.dump(clf, args.out)
    print("Saved:", args.out)


if __name__ == "__main__":
    main()
