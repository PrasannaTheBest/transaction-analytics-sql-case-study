"""Re-run every answer in the case study from the source spreadsheet, without needing MySQL.

    pip install -r requirements.txt
    python verify.py
"""
import re
from pathlib import Path

import duckdb
import pandas as pd

ROOT = Path(__file__).resolve().parent
COLUMNS = ["Transaction_Time", "User_Id", "Transaction_Amt", "Narration", "Transaction_Type", "Txn_id", "Month", "Month2"]


def load() -> duckdb.DuckDBPyConnection:
    df = pd.read_excel(ROOT / "dataset" / "SQL_Ready_Transaction_Data.xlsx", sheet_name="Raw_Data")
    df.columns = COLUMNS
    df["Month"] = pd.to_datetime(df["Transaction_Time"]).dt.month
    con = duckdb.connect()
    con.register("transactions", df)
    return con


def queries(name: str) -> list[str]:
    """The SELECT statements of one .sql file, exactly as written for MySQL."""
    text = re.sub(r"--.*", "", (ROOT / "sql" / f"{name}.sql").read_text(encoding="utf-8"))
    return [s.strip() for s in text.split(";") if s.strip() and not s.strip().upper().startswith("USE ")]


def run() -> dict[str, pd.DataFrame]:
    con = load()
    return {q: con.execute(queries(q)[0]).df() for q in ("q1", "q2", "q4", "q5")} | {"q3": con.execute(queries("q3")[1]).df()}


if __name__ == "__main__":
    for name, df in sorted(run().items()):
        print(f"\n{name.upper()}\n{df.to_string(index=False)}")
