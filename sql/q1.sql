-- =====================================================================
-- Q1: 7th Highest DEBIT Amount Through IMPS
-- =====================================================================
-- Business objective: Identify the 7th highest single DEBIT transaction
-- routed through the IMPS channel, to benchmark high-value IMPS outflows.
-- =====================================================================

USE transaction_analytics;

SELECT Txn_id, User_Id, Transaction_Amt, Transaction_Time
FROM (
    SELECT
        Txn_id,
        User_Id,
        Transaction_Amt,
        Transaction_Time,
        RANK() OVER (ORDER BY Transaction_Amt DESC) AS rnk
    FROM transactions
    WHERE Narration = 'IMPS'
      AND Transaction_Type = 'DEBIT'
) ranked
WHERE rnk = 7;

-- Reference: top 10 IMPS DEBIT amounts for context
SELECT Txn_id, User_Id, Transaction_Amt, Transaction_Time
FROM transactions
WHERE Narration = 'IMPS'
  AND Transaction_Type = 'DEBIT'
ORDER BY Transaction_Amt DESC
LIMIT 10;

-- Expected output (rank 7): Txn_id = 64B08A24, User_Id = 8,
-- Transaction_Amt = 9525, Transaction_Time = 2020-01-16
