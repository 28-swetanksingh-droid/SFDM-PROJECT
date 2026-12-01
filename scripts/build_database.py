"""Build data/bankchurners.db from data/BankChurners.csv and verify the split.
Run from the repo root:  python scripts/build_database.py
"""
import sqlite3
from pathlib import Path
import pandas as pd

ROOT = Path(__file__).resolve().parent.parent
raw = pd.read_csv(ROOT / "data" / "BankChurners.csv")

db_path = ROOT / "data" / "bankchurners.db"
if db_path.exists():
    db_path.unlink()
conn = sqlite3.connect(db_path)
raw.to_sql("raw_bankchurners", conn, index=False)
conn.executescript((ROOT / "sql" / "00_schema_split.sql").read_text())

# --- verification: row counts and join integrity ---------------------------
n_raw = conn.execute("SELECT COUNT(*) FROM raw_bankchurners").fetchone()[0]
counts = {t: conn.execute(f"SELECT COUNT(*) FROM {t}").fetchone()[0]
          for t in ["customers", "accounts", "activity", "v_customer_360"]}
print("raw rows:", n_raw, "| split tables:", counts)
assert all(v == n_raw for v in counts.values()), "join changed the row count!"
churn = conn.execute("SELECT ROUND(100.0*SUM(churned)/COUNT(*),2) FROM v_customer_360").fetchone()[0]
print("churn % via joined view:", churn)
conn.commit(); conn.close()
