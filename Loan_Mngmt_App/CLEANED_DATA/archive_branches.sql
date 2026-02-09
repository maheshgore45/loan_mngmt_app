USE DATABASE PROJECT;

USE SCHEMA CLEANED_DATA;

CREATE OR REPLACE TABLE ARCHIVE_BRANCH (
    BRANCH_ID       VARCHAR(20) PRIMARY KEY,
    BRANCH_NAME     VARCHAR(100),
    REGION          VARCHAR(20),       -- Standardized (e.g., 'SOUTH')
    CITY            VARCHAR(50),
    STATE           VARCHAR(2),        -- Standardized ISO Code (e.g., 'TN')
    COUNTRY         VARCHAR(50),       -- Standardized 'India'
    OPEN_DATE       DATE,              -- Real Date Object
    STATUS          VARCHAR(20),       -- Standardized 'ACTIVE'
    ETL_LOAD_DATE   TIMESTAMP_NTZ DEFAULT CURRENT_TIMESTAMP()
);

SELECT * FROM ARCHIVE_BRANCH;

TRUNCATE TABLE ARCHIVE_BRANCH;

