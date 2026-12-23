![Transaction Analytics Case Study: Five product questions about digital payments, answered in SQL](docs/banner.svg)

[Study guide](docs/GUIDE.md) · [Study guide as PDF](docs/GUIDE.pdf)

[![CI](https://github.com/PrasannaTheBest/transaction-analytics-sql-case-study/actions/workflows/ci.yml/badge.svg)](https://github.com/PrasannaTheBest/transaction-analytics-sql-case-study/actions/workflows/ci.yml)

A product manager needs quick, trustworthy answers from raw payment data: which channel matters, who stays, who is most active.

*Written in August 2026 as a product management internship assignment.*

## Questions and answers

| # | Question | Answer | SQL idea |
|---|---|---|---|
| 1 | 7th highest IMPS debit | ₹9,525 (`64B08A24`) | `RANK()` |
| 2 | Transactions per channel | IMPS 272, IFT 89, UPI 86, NEFT 33, RTGS 21 | `GROUP BY` |
| 3 | How are load amounts spread? | Even, from ₹108 to ₹9,950, mean ₹4,894, no outliers | aggregates, quartiles |
| 4 | Do users stay? | All 8 of the January group were active in July | cohort with a CTE |
| 5 | Most active user | User 8 (net −₹35,804) | conditional `SUM`, `PERCENT_RANK()` |

![Monthly cohorts](visualizations/cohort_matrix.png)

The full write-up is in the **[30-page report](reports/Transaction_Analytics_Report.pdf)**.

## How it works

```mermaid
flowchart LR
    N0["<b>Spreadsheet</b><br/>501 transactions, 10 users"]
    N1["<b>schema.sql</b><br/>typed table with keys"]
    N2["<b>q1 to q5.sql</b><br/>one query per question"]
    N3["<b>Python charts</b><br/>distribution and cohorts"]
    N4["<b>PDF report</b><br/>findings and advice"]
    N5["<b>verify.py</b><br/>tests re-check every answer"]
    N0 --> N1 --> N2 --> N3 --> N4 --> N5
```

- **Frontend:** None. The deliverable is a 30-page PDF report.
- **Backend:** MySQL 8 queries, also runnable in DuckDB without installing a server.
- **Data:** One Excel file with 501 cleaned transactions.
- **Connection:** verify.py reads the same .sql files and runs them on the spreadsheet, so the report and code cannot disagree.

## Run it

Without a database server:

```bash
pip install -r requirements.txt
python verify.py         # runs the same .sql files on the spreadsheet
python -m pytest         # checks every published answer
```

With MySQL 8: run `sql/create_database.sql` and `sql/schema.sql`, import the spreadsheet as CSV, then run `sql/q1.sql` to `sql/q5.sql`.

## Limits

Ten users are far too few to generalise from. The queries work at any size, but these conclusions describe only this sample. The three pictures in `images/` are drawn diagrams of the setup, not screenshots.

## License

[MIT](LICENSE)
