-- =====================================================================
-- schema.sql
-- Defines the "transactions" table used throughout the analysis.
-- Column names are standardized (underscored) versions of the source
-- file's headers for SQL compatibility. Run after create_database.sql.
-- =====================================================================

USE transaction_analytics;

DROP TABLE IF EXISTS transactions;

CREATE TABLE transactions (
    Transaction_Time   DATE            NOT NULL,   -- Date the transaction occurred
    User_Id             INT             NOT NULL,   -- Unique customer identifier
    Transaction_Amt     INT             NOT NULL,   -- Transaction value in INR
    Narration           VARCHAR(10)     NOT NULL,   -- Payment channel: IMPS, IFT, NEFT, RTGS, UPI
    Transaction_Type    VARCHAR(10)     NOT NULL,   -- Direction: CREDIT or DEBIT
    Txn_id              VARCHAR(20)     NOT NULL,   -- Unique transaction identifier
    Month               INT             NOT NULL,   -- Calendar month number (1-7)
    Month2              INT             NOT NULL,   -- Duplicate month indicator (kept from source file)
    PRIMARY KEY (Txn_id),
    INDEX idx_user (User_Id),
    INDEX idx_channel_type (Narration, Transaction_Type),
    INDEX idx_month (Month)
);

-- Quick sanity checks after data load:
-- SELECT COUNT(*) FROM transactions;                         -- expect 501
-- SELECT COUNT(DISTINCT Txn_id) FROM transactions;            -- expect 501 (no duplicates)
-- SELECT Narration, COUNT(*) FROM transactions GROUP BY Narration;
