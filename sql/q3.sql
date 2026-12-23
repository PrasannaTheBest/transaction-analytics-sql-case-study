-- =====================================================================
-- Q3: Bell Curve, Box Plot & Statistical Summary for Load Amount
-- =====================================================================
-- Business objective: Understand the distribution shape of "load"
-- (CREDIT) amounts to detect skew, outliers, and typical top-up ranges.
-- Assumption: "Load amount" = Transaction_Amt of CREDIT transactions.
--
-- MySQL has no built-in STDDEV-free percentile/skew functions in all
-- versions, so this script pulls the raw CREDIT amounts (and basic
-- aggregates) for the distribution; the bell curve, box plot, skewness
-- and kurtosis are computed in Python from this result set
-- (see visualizations/bell_curve.png, visualizations/box_plot.png,
-- and reports/Transaction_Analytics_Report.pdf for the full summary).
-- =====================================================================

USE transaction_analytics;

-- Raw load amounts (input to statistical/visual analysis)
SELECT Transaction_Amt
FROM transactions
WHERE Transaction_Type = 'CREDIT';

-- Basic aggregate summary directly in SQL
SELECT
    COUNT(*)                              AS n_credit_txns,
    ROUND(AVG(Transaction_Amt), 2)        AS mean_amt,
    MIN(Transaction_Amt)                  AS min_amt,
    MAX(Transaction_Amt)                  AS max_amt,
    ROUND(STDDEV_SAMP(Transaction_Amt), 2) AS stddev_amt
FROM transactions
WHERE Transaction_Type = 'CREDIT';

-- Quartiles (MySQL 8.0+ using PERCENTILE_CONT via a window, or manual
-- approach below using NTILE as a portable fallback)
SELECT
    Transaction_Amt,
    NTILE(4) OVER (ORDER BY Transaction_Amt) AS quartile
FROM transactions
WHERE Transaction_Type = 'CREDIT';

-- Expected aggregate output:
-- n_credit_txns = 352 | mean_amt = 4894.26 | min_amt = 108
-- max_amt = 9950 | stddev_amt = 2914.07
-- Q1 ~= 2329 | Median ~= 4707.50 | Q3 ~= 7492 | IQR ~= 5163
-- Skewness ~= 0.049 (approx. symmetric) | Kurtosis ~= -1.24 (platykurtic)
-- No statistical outliers detected beyond 1.5x IQR fences.
