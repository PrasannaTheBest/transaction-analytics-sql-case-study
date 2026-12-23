-- =====================================================================
-- create_database.sql
-- Creates the database used for the Transaction Analytics Case Study.
-- Run this first, before schema.sql, in MySQL Workbench (or any MySQL
-- client). Data is imported separately via Workbench's Table Data
-- Import Wizard from dataset/SQL_Ready_Transaction_Data.xlsx
-- (exported to CSV) — see README.md, "How to Reproduce".
-- =====================================================================

DROP DATABASE IF EXISTS transaction_analytics;

CREATE DATABASE transaction_analytics
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;

USE transaction_analytics;
