# Transaction Analytics Case Study: study guide

For revising the project before an interview. A [PDF version](GUIDE.pdf) is next to this file.

## In one minute

A product manager needs quick, trustworthy answers from raw payment data: which channel matters, who stays, who is most active.

**Built with:** MySQL 8, SQL, Python, pandas, DuckDB, Matplotlib

## How it flows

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

## The parts and how they connect

| Part | What it is |
|---|---|
| Frontend | None. The deliverable is a 30-page PDF report. |
| Backend | MySQL 8 queries, also runnable in DuckDB without installing a server. |
| Data | One Excel file with 501 cleaned transactions. |
| Connection | verify.py reads the same .sql files and runs them on the spreadsheet, so the report and code cannot disagree. |

## Read the code in this order

1. `sql/q4.sql`: the cohort query, the most useful pattern here
2. `sql/q1.sql`: RANK for the nth highest value
3. `sql/q5.sql`: conditional SUM and PERCENT_RANK
4. `verify.py`: how the answers are checked

## Basics to know

| Term | Meaning |
|---|---|
| **RANK vs DENSE_RANK** | After a tie, RANK skips numbers and DENSE_RANK does not. |
| **Cohort** | A group of users who started in the same period, followed over time. |
| **Retention** | The share of a cohort still active later. |
| **Conditional aggregation** | SUM(CASE WHEN ...) to total only some rows. |
| **IQR** | The middle 50% of values, used to spot outliers. |

## Interview questions

**Which finding matters most?**

IMPS carries 54% of transactions, so a failure there hurts more users than any other channel.

**Why RANK and not LIMIT 1 OFFSET 6?**

OFFSET counts rows, so ties would shift the answer. RANK keeps tied amounts at the same position.

**What would you distrust?**

Ten users is far too few to generalise from. The method scales, but the conclusions do not.

## Where this is used

Payment apps and banks track channel mix and retention exactly this way.

## What to improve next

- **Bigger sample:** Run the same queries on a public dataset with thousands of users.
- **Dashboard:** Build the five answers as a one-page Power BI report.
- **Weekly cohorts:** Change the cohort query to weeks and compare the shapes.

## What to learn

- [ ] RANK and DENSE_RANK
- [ ] Cohort retention in SQL
- [ ] Conditional aggregation
- [ ] Writing for a product audience
