USE DATABASE PROJECT;

USE SCHEMA QUARANTINE;

CREATE OR REPLACE TABLE LOANS_REJECTED (
    LOAN_ID            STRING,
    BORROWER_ID        STRING,
    BRANCH_ID          STRING,
    LOAN_TYPE          STRING,
    PRINCIPAL_AMOUNT   STRING,
    INTEREST_RATE      STRING,
    TENURE_MONTHS      STRING,
    DISBURSE_DATE      STRING,
    LOAN_STATUS        STRING,
    SECURITY_TYPE      STRING,
    UPDATED_AT         STRING,

    ERROR_FLAG         NUMBER(1),      -- 0 = invalid
    ERROR_REASON       STRING,         -- reason text

    LOAD_TS            TIMESTAMP_LTZ DEFAULT CURRENT_TIMESTAMP(),
    SOURCE_FILE_NAME   STRING
);

select * from loans_rejected;

truncate table loans_rejected;