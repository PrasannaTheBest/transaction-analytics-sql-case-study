-- =====================================================================
-- Q5: Top 10 Percentile Users by Net Amount (DEBIT - CREDIT)
-- =====================================================================
-- Business objective: Identify the highest-value/most active users by
-- net transactional position, for targeted engagement strategy.
-- Net Amount = SUM(DEBIT) - SUM(CREDIT) per user.
-- =====================================================================

USE transaction_analytics;

WITH user_net AS (
    SELECT
        User_Id,
        SUM(CASE WHEN Transaction_Type = 'DEBIT'  THEN Transaction_Amt ELSE 0 END) -
        SUM(CASE WHEN Transaction_Type = 'CREDIT' THEN Transaction_Amt ELSE 0 END)
        AS Net_Amount
    FROM transactions
    GROUP BY User_Id
),
ranked AS (
    SELECT
        User_Id,
        Net_Amount,
        PERCENT_RANK() OVER (ORDER BY Net_Amount DESC) AS pct_rank
    FROM user_net
)
SELECT User_Id, Net_Amount
FROM ranked
WHERE pct_rank <= 0.10
ORDER BY Net_Amount DESC;

-- Full ranked list of all users, for reference
SELECT
    User_Id,
    SUM(CASE WHEN Transaction_Type = 'DEBIT'  THEN Transaction_Amt ELSE 0 END) -
    SUM(CASE WHEN Transaction_Type = 'CREDIT' THEN Transaction_Amt ELSE 0 END)
    AS Net_Amount
FROM transactions
GROUP BY User_Id
ORDER BY Net_Amount DESC;

-- Expected output (top 10 percentile, n=10 users -> top 1 user):
-- User_Id = 8, Net_Amount = -35804
