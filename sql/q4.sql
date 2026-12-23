-- =====================================================================
-- Q4: Monthly Cohort View of Active Users (DEBIT Transactions)
-- =====================================================================
-- Business objective: Track retention — do users who first transact
-- (via DEBIT) in a given month continue to be active in later months?
-- Assumption: "Active user" = performed >= 1 DEBIT transaction in the
-- given calendar month, per assignment instruction.
-- =====================================================================

USE transaction_analytics;

WITH first_month AS (
    SELECT User_Id, MIN(Month) AS cohort_month
    FROM transactions
    WHERE Transaction_Type = 'DEBIT'
    GROUP BY User_Id
),
active_months AS (
    SELECT DISTINCT User_Id, Month
    FROM transactions
    WHERE Transaction_Type = 'DEBIT'
)
SELECT
    f.cohort_month,
    a.Month AS active_month,
    COUNT(DISTINCT a.User_Id) AS active_users
FROM first_month f
JOIN active_months a ON a.User_Id = f.User_Id
GROUP BY f.cohort_month, a.Month
ORDER BY f.cohort_month, a.Month;

-- Pivoted view (cohort_month as rows, active_month 1-7 as columns)
-- can be built in Excel/Python from the long-format result above;
-- see visualizations/cohort_matrix.png for the rendered matrix.

-- Expected output (cohort_month x active_month -> active_users):
-- 2020-01 (8 users): Jan=8 Feb=5 Mar=8 Apr=7 May=7 Jun=7 Jul=8
-- 2020-02 (1 user):  Jan=0 Feb=1 Mar=0 Apr=1 May=1 Jun=0 Jul=1
-- 2020-03 (1 user):  Jan=0 Feb=0 Mar=1 Apr=1 May=1 Jun=1 Jul=1
