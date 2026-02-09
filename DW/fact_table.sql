USE DATABASE PROJECT;

USE SCHEMA DW;

CREATE OR REPLACE TABLE FACT_LOAN_TXN (
    TXN_ID              VARCHAR(50) ,
    TXN_LINE_ID         VARCHAR(10) ,    
    SK_DATE             NUMBER(38,0) ,  -- Links to DIM_DATE
    SK_BORROWER         NUMBER(38,0) ,  -- Links to DIM_BORROWER
    SK_LOAN             NUMBER(38,0) ,  -- Links to DIM_LOAN
    SK_BRANCH           NUMBER(38,0) ,  -- Links to DIM_BRANCH    
    AMOUNT              NUMBER(18,2),
    INTEREST_COMPONENT  NUMBER(18,2),
    FEE_COMPONENT       NUMBER(18,2),    
    TXN_TYPE            VARCHAR(50),  -- e.g., 'Disbursement', 'Repayment'
    PAYMENT_MODE        VARCHAR(50),  -- e.g., 'UPI', 'NEFT'
    TXN_STATUS          VARCHAR(20),  -- e.g., 'SUCCESS', 'FAILED'    
    PRIMARY KEY (TXN_ID, TXN_LINE_ID)
);

SELECT * FROM FACT_LOAN_TXN;

SHOW TABLES;

TRUNCATE TABLE FACT_LOAN_TXN;