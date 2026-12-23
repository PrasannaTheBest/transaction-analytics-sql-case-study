-- =====================================================================
-- Q2: Number of Transactions Category-Wise (UPI, IMPS, RTGS, NEFT, IFT)
-- =====================================================================
-- Business objective: Understand channel-wise transaction volume to
-- prioritise reliability investment and UX focus by payment rail.
-- =====================================================================

USE transaction_analytics;

SELECT
    Narration AS Category,
    COUNT(*) AS No_of_Txns,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM transactions), 1) AS Pct_of_Total
FROM transactions
GROUP BY Narration
ORDER BY No_of_Txns DESC;

-- Expected output:
-- IMPS  272  54.3%
-- IFT    89  17.8%
-- UPI    86  17.2%
-- NEFT   33   6.6%
-- RTGS   21   4.2%
